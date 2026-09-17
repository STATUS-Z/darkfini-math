"""Generate spec/registry.yaml from the layer-marked spec/model.tex.

Layer markers are the only required metadata:

    % LAYER: <Syn|Sem|Met|App|Align|Gate>

Every ``\\begin{aligned}...\\end{aligned}`` block after a marker is one formula.
Every ``\\boxed{...}`` block is also extracted.

The file is generated, never hand-edited. Run:

    python3 tools/build_registry.py
"""

import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
MODEL = ROOT / "spec" / "model.tex"
OUT = ROOT / "spec" / "registry.yaml"

PALETTE = {
    "Syn": "#007ec6",
    "Sem": "#8b5cf6",
    "Met": "#d4a017",
    "App": "#2da44e",
    "Align": "#fe7d37",
    "Gate": "#cf222e",
}

DEFAULT_LAYER = "Gate"


def find_markers(text):
    """Return [(position, layer_name)] for every LAYER marker."""
    return [
        (m.start(), m.group(1))
        for m in re.finditer(r"%\s*LAYER:\s*(\w+)", text)
    ]


def layer_at(pos, markers):
    """The layer in force at *pos*: the last marker at or before it."""
    cur = DEFAULT_LAYER
    for p, name in markers:
        if p <= pos:
            cur = name
        else:
            break
    return cur if cur in PALETTE else DEFAULT_LAYER


def extract_blocks(text):
    """Every aligned or boxed block, in source order."""
    pats = [
        re.compile(r"\\begin\{aligned\}.*?\\end\{aligned\}", re.S),
        re.compile(r"\\boxed\{(?:[^{}]|\{[^{}]*\})*\}", re.S),
    ]
    hits = []
    for pat in pats:
        for m in pat.finditer(text):
            hits.append((m.start(), m.group(0)))
    hits.sort()
    return hits


def main() -> int:
    if not MODEL.exists():
        print(f"missing {MODEL}", file=sys.stderr)
        return 1

    text = MODEL.read_text()
    markers = find_markers(text)
    if not markers:
        print("no LAYER markers found in spec/model.tex", file=sys.stderr)
        return 1

    blocks = extract_blocks(text)
    if not blocks:
        print("no aligned or boxed blocks found", file=sys.stderr)
        return 1

    formulas = []
    for idx, (pos, latex) in enumerate(blocks, 1):
        fid = f"F-{idx:03d}"
        formulas.append(
            {
                "id": fid,
                "gate": fid,
                "layer": layer_at(pos, markers),
                "latex": latex,
            }
        )

    data = {"version": 2, "palette": PALETTE, "formulas": formulas}
    OUT.write_text(yaml.safe_dump(data, sort_keys=False, allow_unicode=True))
    print(f"wrote {OUT.relative_to(ROOT)} with {len(formulas)} formulas")

    counts = {}
    for f in formulas:
        counts[f["layer"]] = counts.get(f["layer"], 0) + 1
    for layer in PALETTE:
        if layer in counts:
            print(f"  {layer}: {counts[layer]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
