"""Lean bridge: elaborate the metamathematics layer and report a gate row.

This is the `Met = Lean_4 x TheoremSet` component made executable.

The bridge refuses rather than guesses. If the toolchain is absent, the row is
`verified: false` with an explicit reason — never a silent pass.
"""

import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "metamathematics" / "lean"

# The declarations the Lean layer claims to prove. The bridge checks that each
# name appears in the elaborated sources; it does not re-implement Lean.
DECLARATIONS = (
    "closure",
    "compose_assoc",
    "compose_eps",
    "eps_compose",
    "monoid_laws",
    "closed_under_compose",
)


def toolchain() -> dict:
    lean = shutil.which("lean")
    lake = shutil.which("lake")
    return {
        "lean": lean,
        "lake": lake,
        "available": bool(lean or lake),
    }


def declared_theorems() -> dict:
    """Every declaration claimed by the Lean layer, and whether its source has it."""
    report = {}
    corpus = ""
    for path in sorted(LEAN_DIR.glob("*.lean")):
        corpus += path.read_text()
    for name in DECLARATIONS:
        present = f"theorem {name}" in corpus or f"def {name}" in corpus
        report[name] = {
            "verified": present,
            "reason": None if present else f"declaration '{name}' not found in metamathematics/lean/*.lean",
        }
    return report


def elaborate() -> dict:
    """Run Lean on the root module."""
    tc = toolchain()
    if not tc["available"]:
        return {
            "verified": False,
            "reason": "refused: Lean toolchain absent (no lean or lake on PATH)",
            "toolchain": tc,
        }
    if not LEAN_DIR.exists():
        return {
            "verified": False,
            "reason": "refused: metamathematics/lean missing",
            "toolchain": tc,
        }

    proc = subprocess.run(
        [tc["lean"], "Closure.lean"],
        cwd=LEAN_DIR,
        capture_output=True,
        text=True,
        timeout=3600,
    )
    output = (proc.stdout or "") + (proc.stderr or "")
    # `lean` exits 0 even when it reports errors. The output is the truth.
    if proc.returncode != 0 or "error:" in output:
        return {
            "verified": False,
            "reason": f"Lean elaboration failed: {output.strip()[:800]}",
            "toolchain": tc,
        }
    return {"verified": True, "reason": None, "toolchain": tc}


def main(argv) -> int:
    report = {
        "toolchain": toolchain(),
        "elaboration": elaborate(),
        "declarations": declared_theorems(),
    }
    print(json.dumps(report, indent=2))
    ok = report["elaboration"]["verified"] and all(
        d["verified"] for d in report["declarations"].values()
    )
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
