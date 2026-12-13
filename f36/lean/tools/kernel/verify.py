"""Full, single-process external-kernel audit from the clean project's LEAN_PATH."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import shutil
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import AXIOMS, PROJECT, Verification, require, sha256, write_json
from recover import EXPECTED
from roots import CURRENT, PLAN, DEFINITIONS

STREAMS = ("full", "reference", "axioms", "primitives")


def has_literals(path):
    with path.open("rb") as stream:
        return any(b'"strVal":' in line for line in stream)


def inputs(paths):
    return {str(p): {"bytes":p.stat().st_size,"sha256":sha256(p)} for p in paths}
