"""The Darkfini harness: run the gate, print the table.

Single entrypoint for `make gate` and CI. Exit code is 0 only when every row is
measured or explicitly refused.

Usage:
    python3 verify/harness.py            # full gate table
    python3 verify/harness.py LEAN-BUILD # one row
"""

import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
GATES = ROOT / "gates" / "status.json"

LAYER_ORDER = (
    "syntax",
    "semantics",
    "metamathematics",
    "applications",
    "alignment",
    "gate",
)


def print_table(table: dict, only: str | None) -> None:
    rows = table.get("rows") or {}

    if only:
        row = rows.get(only)
        print(f"\n{'row':<26} {'E':<3} {'ok':<5} layer              reason")
        print("-" * 100)
        if row is None:
            print(f"{only:<26} {'-':<3} {'MISS':<5} {'-':<18} no such gate row")
        else:
            mark = "PASS" if row["verified"] else "FAIL"
            print(
                f"{only:<26} {row.get('evidence', '-'):<3} {mark:<5} "
                f"{str(row.get('layer') or '-'):<18} {row.get('reason') or ''}"
            )
        print("-" * 100)
        return

    by_layer = {}
    for key, row in rows.items():
        by_layer.setdefault(row.get("layer") or "unlayered", []).append((key, row))

    for layer in LAYER_ORDER + ("unlayered",):
        entries = by_layer.get(layer)
        if not entries:
            continue
        print(f"\n[{layer.upper()}]")
        for key, row in sorted(entries):
            mark = "PASS" if row["verified"] else "FAIL"
            reason = row.get("reason") or ""
            print(f"  {key:<24} E={row.get('evidence', '-'):<2} {mark:<5} {reason}")

    print("\n" + "=" * 100)
    print(f"rows:              {len(rows)}")
    print(f"evidence histogram: {dict(sorted(table.get('evidence_histogram', {}).items()))}")
    print(f"gate:              {table.get('gate')}")
    print(f"no_silent_defaults: {table.get('no_silent_defaults')}")
    print(f"all_measured:      {table.get('all_measured')}")


def main() -> int:
    only = sys.argv[1] if len(sys.argv) > 1 else None
    cmd = [sys.executable, str(ROOT / "verify" / "gate.py")]
    if only:
        cmd.append(only)

    proc = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)

    if not GATES.exists():
        print("gate table was not written", file=sys.stderr)
        print(proc.stderr, file=sys.stderr)
        return 1

    print_table(json.loads(GATES.read_text()), only)

    if proc.returncode != 0 and not only:
        print(proc.stderr, file=sys.stderr)

    return proc.returncode


if __name__ == "__main__":
    sys.exit(main())
