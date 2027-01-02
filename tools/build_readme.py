"""Generate README.md from spec/registry.yaml and gates/status.json.

The README is a *view* of the gate table, never an independent claim. Every
formula it prints is paired with the row that backs it, so a claim cannot drift
from its evidence.

Run:

    python3 tools/build_readme.py
"""

import json
import sys
import urllib.parse
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
REG_PATH = ROOT / "spec" / "registry.yaml"
GATE_PATH = ROOT / "gates" / "status.json"


def badge(label, value, color):
    return (
        f"![{label}](https://img.shields.io/badge/"
        f"{urllib.parse.quote(str(label))}-{urllib.parse.quote(str(value))}-"
        f"{color.lstrip('#')}?style=for-the-badge)"
    )


def load():
    if not REG_PATH.exists():
        raise SystemExit(f"missing {REG_PATH}; run tools/build_registry.py first")
    if not GATE_PATH.exists():
        raise SystemExit(f"missing {GATE_PATH}; run make gate first")
    reg = yaml.safe_load(REG_PATH.read_text())
    gate = json.loads(GATE_PATH.read_text())
    return reg, gate


def render(reg, gate):
    pal = reg["palette"]
    rows = gate.get("rows", {})
    out = []

    out.append("# darkfini-math\n")
    out.append(
        "> A claim that never met a test is rumor. "
        "If it cannot be re-run, it does not count.\n"
    )

    out.append("## 5-second read\n")
    out.append(
        "$$\n\\mathfrak{D}"
        "=\\bigl(\\mathsf{Syn},\\mathsf{Sem},\\mathsf{Met},"
        "\\mathsf{App},\\mathsf{Align},\\mathsf{Gate}\\bigr)\n$$\n"
    )
    out.append(" ".join(badge(k, k, v) for k, v in pal.items()) + "\n")

    total = len(reg["formulas"])
    e4 = sum(1 for f in reg["formulas"] if rows.get(f["gate"], {}).get("evidence") == 4)
    out.append(
        f"**{e4}/{total}** formulas carry a Lean proof (evidence 4). "
        f"The remaining **{total - e4}** are structural claims: present, "
        f"extracted, and named `proof missing`.\n"
    )

    # Named rows: families that are not formulas but are still gate rows.
    #
    # `ALIGN-*`, `EXEC-*`, `LAYER-*` and `REPLICATOR-*` exist in the gate table
    # and were invisible here, because this renderer only walked the formula
    # registry. A row a reader cannot find is a row that does not exist as far as
    # the README is concerned — and the README is the machine-generated
    # presentation of the gate.
    families = {}
    for rid, row in rows.items():
        for fam in ("REPLICATOR", "ALIGN", "EXEC", "LAYER"):
            if rid.startswith(fam + "-"):
                families.setdefault(fam, []).append((rid, row))
    if families:
        out.append("## Named rows\n")
        out.append(
            "Rows that are not formulas: alignments, executable checks, layer "
            "markers, and the derived-combinator layer.\n"
        )
        for fam in ("REPLICATOR", "ALIGN", "EXEC", "LAYER"):
            if fam not in families:
                continue
            entries = sorted(families[fam])
            e4 = sum(1 for _, r in entries if r.get("evidence") == 4)
            out.append(f"### {fam} — {len(entries)} rows, {e4} at evidence 4\n")
            for rid, row in entries:
                ev = row.get("evidence")
                mark = "✓" if ev == 4 else "·"
                reason = row.get("reason") or row.get("invariant") or ""
                out.append(f"- `{mark}` **{rid}** · E={ev} · {reason}\n")
            out.append("")

    out.append("## 60-second read\n")
    out.append("<details><summary>Layers, semantics, gate rule</summary>\n")
    out.append(
        "Six layers. Four parallel semantics. Every claim is a gate row with "
        "either a measured value or a named refusal.\n"
    )
    out.append(
        "$$E(c)=4\\iff R(\\pi_c)=1\\land\\exists r\\in H:"
        "r.n=c\\land r.v\\neq\\bot\\land r.\\mathrm{proof}\\neq\\bot$$\n"
    )
    out.append(
        "The syntactic layer is the free monoid of chains over seven operators:\n"
    )
    out.append(
        "$$\\mathsf{Syn}"
        "=\\text{free monoid of chains over seven operators.}$$\n"
    )
    out.append("</details>\n")

    out.append("## Full registry\n")
    for f in reg["formulas"]:
        fid, layer, latex = f["id"], f["layer"], f["latex"]
        row = rows.get(f["gate"], {})
        ev = row.get("evidence", "?")
        reason = row.get("reason") or ""
        proof = row.get("proof")
        ev_color = pal["App"] if str(ev) == "4" else pal["Gate"]

        out.append(
            f"### {fid} · {layer} "
            f"{badge('layer', layer, pal[layer])} "
            f"{badge('E', ev, ev_color)}"
            + (f" {badge('proof', 'lean', pal['Met'])}" if proof else "")
            + "\n"
        )
        out.append("$$\n" + latex + "\n$$\n")
        out.append("```latex\n" + latex + "\n```\n")
        if proof:
            out.append(f"*proof:* `{proof}`\n")
        if reason:
            out.append(f"*reason:* `{reason}`\n")

    out.append("## Alignment system\n")
    out.append("Nine D&D cells over two predicates.\n")
    out.append(
        "$$\\mathrm{Align}_I(\\Gamma)\\in\\{-1,0,+1\\},"
        "\\quad \\Delta V(\\Gamma)\\in\\{-1,0,+1\\}$$\n"
    )
    for cell in ["LG", "NG", "CG", "LN", "TN", "CN", "LE", "NE", "CE"]:
        out.append(f"- {badge(cell, cell, pal['Align'])}")
    out.append("")

    out.append("## Darkfiniyn\n")
    out.append(
        "Federated tool: `status-z/darkfiniyn`. "
        "Run `darkfiniyn mcp` and `darkfiniyn detect <repo>`.\n"
    )

    out.append("## Legacy\n")
    out.append("`legacy/` holds the old algebra scaffold. Unverified. Rumor.\n")

    out.append("## Reproduce\n")
    out.append("```sh\nmake gate      # regenerate gates/status.json\n")
    out.append("make readme    # regenerate this file from the gate\n```\n")
    out.append(
        "CI fails when `make readme` changes this file, so the README cannot "
        "drift from the gate.\n"
    )
    return "\n".join(out)


def main() -> int:
    reg, gate = load()
    (ROOT / "README.md").write_text(render(reg, gate))
    print("README.md written")
    return 0


if __name__ == "__main__":
    sys.exit(main())
