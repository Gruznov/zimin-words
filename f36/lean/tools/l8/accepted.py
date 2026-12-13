"""Load an accepted helper module by file name under a distinct module name.

Several accepted tools share basenames with the L8 tools (kernel_roots.py, proof_paths.py,
verify.py). Loading them by path keeps the accepted files unchanged and avoids importing an L8 file
in their place.
"""
import importlib.util
from pathlib import Path
import sys

TOOLS = Path(__file__).resolve().parents[1]


def load(name, relative):
    if name in sys.modules:
        return sys.modules[name]
    spec = importlib.util.spec_from_file_location(name, TOOLS / relative)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module
