"""Tiny test runner for Python exercises. Prints ✓ / ✗ per case, then a total.

In a test.py:

    import sys, pathlib; sys.path.insert(0, str(pathlib.Path(__file__).parents[2] / "lib"))
    from check import check, done, load
    sol = load(__file__)
    check("example", lambda: sol.count([1, 2]), 2)
    done()
"""
import asyncio
import importlib.util
import inspect
import os
import pathlib
import sys
from pprint import pformat

_passed = 0
_failed = 0


def check(name, run, expected):
    global _passed, _failed
    try:
        actual = run()
        if inspect.isawaitable(actual):
            actual = asyncio.run(_await(actual))
        if actual == expected:
            _passed += 1
            print(f"  ✓ {name}")
        else:
            _failed += 1
            print(f"  ✗ {name}")
            print(f"      expected: {pformat(expected, width=100)}")
            print(f"      actual:   {pformat(actual, width=100)}")
    except Exception as e:  # noqa: BLE001 - report every failure the same way
        _failed += 1
        print(f"  ✗ {name}")
        print(f"      threw: {type(e).__name__}: {e}")


async def _await(x):
    return await x


def done():
    print("")
    print(f"All {_passed} passed." if _failed == 0 else f"{_passed} passed, {_failed} failed.")
    if _failed:
        sys.exit(1)


def load(test_file):
    """Load exercises/NN/solution.py, unless IMPL points somewhere else."""
    path = os.environ.get("IMPL") or str(pathlib.Path(test_file).parent / "solution.py")
    spec = importlib.util.spec_from_file_location("solution", path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod
