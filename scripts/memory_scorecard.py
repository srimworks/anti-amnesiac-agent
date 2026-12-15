#!/usr/bin/env python3
"""Backward-compatible wrapper delegating to skills/anti-amnesiac-memory/scripts/memory_scorecard.py."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

_CANONICAL = (
    Path(__file__).resolve().parent.parent / "skills" / "anti-amnesiac-memory" / "scripts" / "memory_scorecard.py"
)
_SPEC = importlib.util.spec_from_file_location("_aam_memory_scorecard", _CANONICAL)
assert _SPEC is not None and _SPEC.loader is not None
_MOD = importlib.util.module_from_spec(_SPEC)
sys.modules[_SPEC.name] = _MOD
_SPEC.loader.exec_module(_MOD)

for _name in dir(_MOD):
    if not _name.startswith("__"):
        globals()[_name] = getattr(_MOD, _name)

if __name__ == "__main__":
    raise SystemExit(_MOD.main())
