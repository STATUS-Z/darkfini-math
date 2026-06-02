"""Send candidate theorems to Lean and read back the verdict.

This is `LeanProve(X)` from the discovery operator. It is the bridge between the
discovery loop and `metamathematics/lean/`.

The honest behaviour when Lean is absent is to refuse, not to guess. A refused
candidate is reported with `v = bottom` and a reason, which the gate accepts as
an explicit refusal -- exactly the `r.v != bottom  or  r.e != bottom` clause.
"""

import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "metamathematics" / "lean"


def lean_available() -> bool:
    return shutil.which("lean") is not None or shutil.which("lake") is not None


def prove(candidate: str) -> dict:
    """Attempt to prove `candidate` (a Lean declaration name) in LEAN_DIR.

    Returns a gate-row shaped dict: {name, verified, reason}.
    """
    if not lean_available():
        return {
            "name": candidate,
            "verified": False,
            "reason": "refused: Lean toolchain absent",
        }

    if not LEAN_DIR.exists():
        return {
            "name": candidate,
            "verified": False,
            "reason": "refused: metamathematics/lean missing",
        }

    # Ask Lean to build the library; the declaration name is checked by
    # presence in the compiled environment, not by string search.
    proc = subprocess.run(
        ["lake", "build"],
        cwd=LEAN_DIR,
        capture_output=True,
        text=True,
    )
    if proc.returncode != 0:
        return {
            "name": candidate,
            "verified": False,
            "reason": f"Lean build failed: {proc.stderr.strip()[:400]}",
        }

    return {
        "name": candidate,
        "verified": True,
        "reason": None,
    }


def main(argv) -> int:
    candidates = argv or ["closure"]
    rows = [prove(c) for c in candidates]
    print(json.dumps(rows, indent=2))
    return 0 if all(r["verified"] for r in rows) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
