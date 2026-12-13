"""Measure one process group on Linux. Preserve a diagnostic receipt on failure."""
import datetime
import hashlib
import json
import os
from pathlib import Path
import resource
import shutil
import signal
import subprocess
import time

import psutil


def sha(path):
    with Path(path).open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def save(path, data):
    tmp = path.with_suffix(path.suffix + ".tmp")
    tmp.write_text(json.dumps(data, sort_keys=True, indent=2) + "\n")
    tmp.replace(path)


def tree_rss(root):
    try:
        children = root.children(recursive=True)
    except psutil.NoSuchProcess:
        children = []
    resident = 0
    for process in [root, *children]:
        try:
            resident += process.memory_info().rss
        except psutil.NoSuchProcess:
            pass
    return resident


def measure(directory, label, cmd, *, cwd, env, inputs, deadline=None,
            rss_limit=8 * 1024**3, min_disk=2 * 1024**3, period=0.1):
    """CPU is wait4 user+system. RSS is sampled sum over live descendants."""
    cmd = list(map(str, cmd))
    directory.mkdir(parents=True, exist_ok=True)
    log = directory / (label + ".log")
    receipt = directory / (label + ".json")
    if receipt.exists():
        raise FileExistsError(receipt)
    start = time.monotonic()
    stats = dict(command=cmd, cwd=str(cwd), inputs=inputs,
                 started_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                 stack=resource.getrlimit(resource.RLIMIT_STACK),
                 sample_period_s=period, rss_limit_bytes=rss_limit, min_disk_bytes=min_disk,
                 log=log.name, rss_tree_peak_bytes=0, samples=0, exit=None, failure=None)
    proc = None
    with log.open("xb", buffering=0) as stream:
        try:
            if shutil.disk_usage(cwd).free <= min_disk:
                raise RuntimeError("disk reserve reached before launch")
            proc = subprocess.Popen(cmd, cwd=cwd, env=env, stdout=stream, stderr=subprocess.STDOUT,
                                    start_new_session=True)
            root = psutil.Process(proc.pid)
            while True:
                rss = tree_rss(root)
                stats["samples"] += 1
                stats["rss_tree_peak_bytes"] = max(stats["rss_tree_peak_bytes"], rss)
                pid, status, usage = os.wait4(proc.pid, os.WNOHANG)
                if pid:
                    break
                if deadline and time.monotonic() >= deadline:
                    raise RuntimeError("wall window reached")
                if rss >= rss_limit:
                    raise RuntimeError(f"tree RSS reserve reached: {rss}")
                if shutil.disk_usage(cwd).free <= min_disk:
                    raise RuntimeError("disk reserve reached")
                time.sleep(period)
        except BaseException as exc:
            stats["failure"] = f"{type(exc).__name__}: {exc}"
            if proc is not None:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                _, status, usage = os.wait4(proc.pid, 0)
            raise
        finally:
            if proc is not None:
                proc.returncode = os.waitstatus_to_exitcode(status)
                stats.update(exit=proc.returncode, user_s=usage.ru_utime, system_s=usage.ru_stime,
                             max_process_rss_bytes=usage.ru_maxrss * 1024)
            stats.update(wall_s=round(time.monotonic() - start, 4), log_sha256=sha(log))
            save(receipt, stats)
    if stats["exit"] != 0:
        raise RuntimeError(f"{label} exited {stats['exit']}; see {log}")
    return stats


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", required=True, type=Path)
    parser.add_argument("--label", required=True)
    parser.add_argument("--input", type=Path, action="append", default=[])
    parser.add_argument("command", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    command = args.command[1:] if args.command[:1] == ["--"] else args.command
    if not command:
        parser.error("missing command")
    measure(args.out.resolve(), args.label, command, cwd=Path.cwd(), env=os.environ.copy(),
            inputs={str(p): sha(p) for p in args.input})
