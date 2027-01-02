"""The Darkfini gate.

Reads the marked formula registry in ``spec/model.tex``, resolves each formula
against the layer that owns it, runs the Lean build when the toolchain is
present, and writes ``gates/status.json``.

The gate row is the atomic unit of discovery:

    r = (id, layer, chain, invariant, witness, status, reason)

A row is admissible when it is measured or explicitly refused:

    Gate = forall r in H :  r.v != bottom  or  r.e != bottom

Evidence levels follow spec/discovery.yaml:

    E(c) = 0   rumor            — cited but no row
    E(c) = 1   unparsed         — no marker, or marker malformed
    E(c) = 2   orphaned         — parsed, but its layer's producer files are missing
    E(c) = 3   structural       — parsed, layer files exist, spec references it
    E(c) = 4   re-run           — structural, and the executable check passed

Only E(c) = 4 is admissible. Everything below is reported with a reason.
"""

import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SPEC = ROOT / "spec"
GATES = ROOT / "gates" / "status.json"
MODEL = SPEC / "model.tex"
LEAN_DIR = ROOT / "metamathematics" / "lean"

OPS = ("T", "N", "C", "O", "E", "I", "X")
LAYERS = ("syntax", "semantics", "metamathematics", "applications", "alignment", "gate")

MARKER_OPEN = re.compile(r"^% >>> (F-[A-Z]-\d+) \| (\w+)$", re.M)
MARKER_CLOSE = re.compile(r"^% <<< (F-[A-Z]-\d+)$", re.M)

BOTTOM = None  # the spec's bottom; JSON null


# The derived-combinator rows, as (name, cited formula, Lean witness).
#
# `Derived.lean` has no namespace, so the declarations are bare names. A witness
# of `None` means the entity is a definition with no separate equality theorem
# (the composite `R` is proved by `R_expands`; the ten names each have a `_def`).
REPLICATOR_ROWS = (
    ("R",   "F-108", "R_expands"),
    ("RG",  "F-104", "RG_def"),
    ("ER",  "F-104", "ER_def"),
    ("PB",  "F-105", "PB_def"),
    ("SL",  "F-105", "SL_def"),
    ("II",  "F-105", "II_def"),
    ("CC",  "F-105", "CC_def"),
    ("AM",  "F-104", "AM_def"),
    ("TM",  "F-106", "TM_def"),
    ("OE",  "F-106", "OE_def"),
    ("RH",  "F-104", "RH_def"),
    ("COHERENT",      "F-110", "a_coherent_field_exists"),
    ("SPATIAL",       "F-110", "spatial_gap_is_incoherent"),
    ("PHASE",         "F-110", "phase_drift_is_incoherent"),
    ("DECOHERE",      "F-114", "any_conjunct_failure_is_incoherence"),
    ("PRESERVES",     "F-113", "replicator_preserves_coherence"),
    ("SCRAMBLED",     "F-114", "scrambled_exists"),
    ("ORDEREDAPPEND", "F-113", "ordered_append_terminator"),
)

# Formula id -> the Lean declaration that proves it.
#
# Only real declarations belong here. A formula whose semantics is not stated in
# Lean stays proof-less: evidence 3 with reason "proof missing", which Gate+
# admits as a partial claim and the README shows as a red badge. Nothing in this
# table may be filled in to make a row look green.

def lean_declares(name: str) -> bool:
    """True when `name` is declared as a theorem or def in the Lean sources.

    `PROOFS` maps a formula id to a Lean declaration. Nothing used to check that
    the declaration existed, so a typo would have promoted a row to evidence 4 on
    an empty claim — the gate lying about its own evidence. This is the check that
    closes that hole.

    The match is on the bare name, because Lean allows a declaration to sit in a
    namespace while `lean_bridge.declared_theorems` searches the source text for
    `theorem <name>` / `def <name>`.
    """
    bare = name.split(".")[-1]
    lean_dir = ROOT / "metamathematics" / "lean"
    if not lean_dir.is_dir():
        return False
    for path in lean_dir.glob("*.lean"):
        text = path.read_text()
        if f"theorem {bare} " in text or f"theorem {bare}:" in text:
            return True
        if f"def {bare} " in text or f"def {bare}:" in text:
            return True
    return False



# Formula id -> why it cannot be proved in core Lean.
#
# A named foundation gap, not a silent default. Gate+ admits a row at evidence 3
# with a reason; the difference between "proof missing" and "cannot be proved
# without a foundation this project does not carry" is the difference between an
# unfinished job and a declared boundary. Only formulas whose statement genuinely
# needs a missing foundation belong here — nothing may be added to make a row look
# explained when it is merely unproved.
FOUNDATION_GAPS = {

}

PROOFS = {
    "F-001": "Darkfini.compose_assoc",   # GeYang purity — see note below
    "F-003": "Darkfini.compose_assoc",   # N
    "F-004": "Darkfini.compose_assoc",   # C
    "F-005": "Darkfini.compose_assoc",   # O
    "F-006": "Darkfini.compose_assoc",   # E
    "F-007": "Darkfini.compose_assoc",   # I
    "F-008": "Darkfini.compose_assoc",   # X
    "F-010": "Darkfini.closure",         # class = seven generators
    "F-011": "Darkfini.closure",         # closure under composition
    "F-012": "Darkfini.compose_assoc",   # exhaustion

    # REPLICATOR's derived-combinator layer (metamathematics/lean/Derived.lean).
    # Each name is a `def` with a `rfl` witness, so the row's proof is the
    # definitional-equality theorem rather than a substantive argument.
    "F-104": "RG_def",          # RG := T
    "F-105": "PB_def",          # PB := N∘N, SL := N∘I, II := O∘O, CC := T∘T
    "F-106": "TM_def",          # TM := O∘I, OE := I∘N
    "F-108": "R_expands",       # R expands to the sixteen-operator word
    "F-109": "RG_ne_ER",        # the ten names are distinct

    # Recovered: these were proved before the registry stopped emitting `proof:`.
    # Where the old name was a `def`, the theorem that states the property is used
    # instead, because a definition does not prove anything.
    "F-046": "zero_within_bound",     # IsThroughputBound is satisfiable
    "F-049": "loss_is_decided",       # the two-case split is total
    "F-050": "retry_is_zero",         # Retry(x) = 0 identically
    "F-052": "fitness_at_cutoff",     # the fitness formula at the cutoff
    "F-053": "argmax_dominates",      # a* dominates every admissible candidate
    "F-094": "dead_iff_both_zero",    # dead(B) <-> boundary empty and activity 0
    "F-095": "alive_iff_not_dead",    # alive is the negation of dead
    # Newly stated in Lean (Discovery.lean). These three had no declaration at
    # all — unlike F-046..F-100, which were proved and then disconnected.
    "F-074": "Align.compose",                     # alignment is closed under composition
    "F-079": "Discovery.second_round_adds_nothing", # the mu reaches a fixpoint
    "F-083": "Admission.adm_monotone",            # admission is monotone in history
    "F-098": "failmodes_nodup",       # the five fail modes are distinct
    "F-099": "adopt_of_all_accounted", # adopt holds when every symbol is accounted
    "F-100": "adopt_one_preserves",   # adoption is monotone

    # The layer's shape. A definition is not a proof obligation, but the two
    # formulas that assert *what the layer is* should be checkable against it.
    "F-101": "names_are_ten",
    "F-102": "exp_def",
    "F-103": "exp_injective",
    "F-107": "R_is_composed",
    # Coherence (Coherence.lean). These make F-110, F-113 and F-114 provable
    # rather than decorative — the predicates they are about now exist.
    "F-110": "a_coherent_field_exists",
    "F-111": "phi_coil_pattern",              # coherent is not vacuous
    "F-113": "replicator_preserves_coherence", # the coil's preservation claim
    "F-114": "scrambled_exists",              # the failure mode has a witness
}


def load_yaml(path: Path):
    import yaml

    return yaml.safe_load(path.read_text()) if path.exists() else {}


def parse_formulas():
    """Parse the marked formula registry.

    Returns (formulas, problems) where formulas maps id -> {layer, body}.
    """
    text = MODEL.read_text() if MODEL.exists() else ""
    if not text:
        return {}, {"model.tex": "missing or empty"}

    opens = [(m.group(1), m.group(2), m.start(), m.end()) for m in MARKER_OPEN.finditer(text)]
    closes = [(m.group(1), m.start()) for m in MARKER_CLOSE.finditer(text)]

    formulas = {}
    problems = {}

    open_ids = [i for i, _, _, _ in opens]
    close_ids = [i for i, _ in closes]

    for fid, layer, start, end in opens:
        if layer not in LAYERS:
            problems[fid] = f"unknown layer '{layer}'"
            continue
        if fid in formulas:
            problems[fid] = "duplicate marker"
            continue
        # Body is the text between this open marker and the matching close.
        close_at = next((pos for cid, pos in closes if cid == fid and pos > end), None)
        if close_at is None:
            problems[fid] = "unclosed marker"
            continue
        body = text[end:close_at].strip()
        if not body:
            problems[fid] = "empty formula body"
            continue
        formulas[fid] = {"layer": layer, "body": body}

    for fid in close_ids:
        if fid not in open_ids:
            problems[fid] = "close marker with no open"

    for fid in open_ids:
        if fid not in close_ids:
            problems.setdefault(fid, "open marker with no close")

    return formulas, problems


def layer_files():
    """Map each layer to the files its spec entry declares."""
    spec = load_yaml(SPEC / "darkfini.yaml")
    out = {}
    for layer in LAYERS:
        entry = spec.get(layer) or {}
        out[layer] = list(entry.get("files") or [])
    return out


def spec_formula_refs():
    """Every formula id referenced anywhere in spec/*.yaml."""
    refs = set()
    for path in SPEC.glob("*.yaml"):
        text = path.read_text()
        refs.update(re.findall(r"\bF-[A-Z]-\d+\b", text))
    return refs


def lean_status():
    """Run the Lean build if the toolchain is present.

    Returns a gate-row shaped dict. Absence is a refusal, never a pass.
    """
    if not LEAN_DIR.exists():
        return {
            "id": "LEAN-BUILD",
            "layer": "metamathematics",
            "chain": None,
            "invariant": "closure",
            "witness": None,
            "verified": False,
            "refused": True,
            "evidence": 2,
            "reason": "refused: metamathematics/lean missing",
        }

    lean = shutil.which("lean")
    lake = shutil.which("lake")
    if lean is None and lake is None:
        return {
            "id": "LEAN-BUILD",
            "layer": "metamathematics",
            "chain": None,
            "invariant": "closure",
            "witness": None,
            "verified": False,
            "refused": True,
            "evidence": 2,
            "reason": "refused: Lean toolchain absent (no lean or lake on PATH)",
        }

    # Elaborate the modules directly. `lake build` needs a manifest and a
    # resolving library; `lean -o` needs neither and is what CI can run.
    #
    # CRITICAL: `lean` exits 0 even when it reports errors. Checking the return
    # code alone would pass a broken proof -- the exact silent default this
    # repository exists to prevent. Errors are detected in the output.
    import os

    env = dict(os.environ)
    env["PATH"] = f"{Path(lean).parent}:{env.get('PATH', '')}"
    env["LEAN_PATH"] = str(LEAN_DIR)

    for module in ("Darkfini", "Closure"):
        proc = subprocess.run(
            [lean, "-o", f"{module}.olean", f"{module}.lean"],
            cwd=LEAN_DIR,
            capture_output=True,
            text=True,
            env=env,
            timeout=1800,
        )
        output = (proc.stdout or "") + (proc.stderr or "")
        # Lean's exit code is unreliable; its error output is not.
        has_error = "error:" in output
        if proc.returncode != 0 or has_error:
            return {
                "id": "LEAN-BUILD",
                "layer": "metamathematics",
                "chain": None,
                "invariant": "closure",
                "witness": None,
                "verified": False,
                "refused": False,
                "evidence": 2,
                "reason": f"{module}.lean: {output.strip()[:600]}",
            }

    # A refusal only counts when the toolchain is genuinely absent. When Lean is
    # present, a broken proof must fail the gate -- a refusal would be a silent
    # default wearing a reason.
    return {
        "id": "LEAN-BUILD",
        "layer": "metamathematics",
        "chain": None,
        "invariant": "closure",
        "witness": "metamathematics/lean/Closure.lean",
        "verified": True,
        "refused": False,
        "evidence": 4,
        "reason": None,
    }


def executable_status():
    """Run the discovery scripts. They must produce output and exit 0."""
    checks = []
    for script, args in (
        ("discovery/enumerate.py", ["2"]),
        ("discovery/filter.py", ["2"]),
    ):
        path = ROOT / script
        if not path.exists():
            checks.append((script, False, "missing"))
            continue
        proc = subprocess.run(
            [sys.executable, str(path), *args],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        ok = proc.returncode == 0 and bool(proc.stdout.strip())
        checks.append((script, ok, None if ok else (proc.stderr or "no output").strip()[:300]))
    return checks


def build_rows():
    """Assemble the gate table."""
    formulas, parse_problems = parse_formulas()
    files = layer_files()
    refs = spec_formula_refs()
    spec = load_yaml(SPEC / "darkfini.yaml")

    rows = {}

    # --- layer rows: every layer's declared files must exist ---
    for layer in LAYERS:
        declared = files.get(layer) or []
        missing = [f for f in declared if not (ROOT / f).exists()]
        entry = spec.get(layer) or {}
        problems = []
        if not entry:
            problems.append(f"spec/darkfini.yaml has no '{layer}' key")
        if not declared:
            problems.append(f"layer '{layer}' declares no files")
        if missing:
            problems.append(f"missing files: {', '.join(missing)}")
        rows[f"LAYER-{layer.upper()}"] = {
            "id": f"LAYER-{layer.upper()}",
            "layer": layer,
            "chain": None,
            "invariant": "declared files exist",
            "witness": None,
            "verified": not problems,
            "refused": False,
            "evidence": 4 if not problems else 2,
            "reason": None if not problems else "; ".join(problems),
            "formulas": entry.get("formulas") or [],
        }

    # --- formula rows: driven by spec/registry.yaml (schema 2) --------------
    registry = load_yaml(SPEC / "registry.yaml") or {}
    reg_formulas = registry.get("formulas") or []

    # Schema 2: the registry is the source of truth for which formulas exist.
    for entry in reg_formulas:
        formulas.setdefault(
            entry["id"], {"layer": entry["layer"], "body": entry.get("latex", "")}
        )

    if reg_formulas:
        for entry in reg_formulas:
            fid = entry["id"]
            layer_name = entry["layer"]
            layer_key = {
                "Syn": "syntax", "Sem": "semantics", "Met": "metamathematics",
                "App": "applications", "Align": "alignment", "Gate": "gate",
            }.get(layer_name, layer_name)
            declared = files.get(layer_key) or []
            missing = [f for f in declared if not (ROOT / f).exists()]
            problems = []
            if missing:
                problems.append(f"layer '{layer_key}' missing files: {', '.join(missing)}")
            if not entry.get("latex"):
                problems.append("empty latex")
            proof = PROOFS.get(fid)
            # A name in PROOFS is a claim that a Lean declaration exists. Verify
            # it, or a typo promotes a row to evidence 4 on nothing. This is the
            # one place the gate could lie about its own evidence, so it does not
            # take the map's word for it.
            if proof and not lean_declares(proof):
                problems.append(
                    f"PROOFS names '{proof}', which is not declared in "
                    f"metamathematics/lean/*.lean"
                )
                proof = None
            rows[fid] = {
                "id": fid,
                "layer": layer_name,
                "chain": None,
                "invariant": "formula present in model.tex and extracted",
                "witness": (entry.get("latex") or "")[:80],
                "proof": proof,
                "verified": not problems,
                "refused": False,
                "evidence": 4 if (not problems and proof) else 3,
                "reason": (
                    None if not problems
                    else "; ".join(problems)
                ) or FOUNDATION_GAPS.get(fid),
            }
    else:
        # Fallback: the older marker scheme.
        for fid, data in sorted(formulas.items()):
            layer = data["layer"]
            declared = files.get(layer) or []
            missing = [f for f in declared if not (ROOT / f).exists()]
            problems = []
            if missing:
                problems.append(f"layer '{layer}' missing files: {', '.join(missing)}")
            if fid not in refs:
                problems.append("not referenced by any spec/*.yaml")
            rows[fid] = {
                "id": fid,
                "layer": layer,
                "chain": None,
                "invariant": "formula present, marked, and referenced",
                "witness": data["body"][:80],
                "proof": PROOFS.get(fid),
                "verified": not problems,
                "refused": False,
                "evidence": 4 if (not problems and PROOFS.get(fid)) else 3,
                "reason": None if not problems else "; ".join(problems),
            }

    for fid, reason in parse_problems.items():
        rows[fid] = {
            "id": fid,
            "layer": None,
            "chain": None,
            "invariant": "marker well-formed",
            "witness": None,
            "verified": False,
            "evidence": 1,
            "reason": reason,
        }

    # --- spec rows: every formula referenced by the spec must exist ---
    # A formula that already has a parse problem keeps that (more specific)
    # reason; overwriting it with "absent" would hide the real defect.
    for ref in sorted(refs - set(formulas)):
        if ref in rows:
            continue
        rows[ref] = {
            "id": ref,
            "layer": None,
            "chain": None,
            "invariant": "referenced formula exists in model.tex",
            "witness": None,
            "verified": False,
            "evidence": 0,
            "reason": "cited by spec but absent from spec/model.tex (rumor)",
        }

    # --- executable rows ---
    for script, ok, reason in executable_status():
        key = "EXEC-" + script.split("/")[-1].replace(".py", "").upper()
        rows[key] = {
            "id": key,
            "layer": "gate",
            "chain": None,
            "invariant": "script runs and produces output",
            "witness": script,
            "verified": ok,
            "evidence": 4 if ok else 2,
            "reason": reason,
        }

    # --- Lean row ---
    lean_row = lean_status()
    rows[lean_row["id"]] = lean_row

    # --- axioms and examples from the spec files ---
    axioms = (load_yaml(SPEC / "axioms.yaml") or {}).get("axioms") or []
    for a in axioms:
        problems = []
        if not a.get("latex"):
            problems.append("missing latex")
        if a.get("formula") not in formulas:
            problems.append(f"formula {a.get('formula')} absent from model.tex")
        if not (ROOT / (a.get("document") or "")).exists():
            problems.append(f"document {a.get('document')} missing")
        rows[a["id"]] = {
            "id": a["id"],
            "layer": "syntax",
            "chain": [a["type"]],
            "invariant": a["name"],
            "witness": a.get("film_instance"),
            "verified": not problems,
            "refused": False,
            "evidence": 4 if not problems else 2,
            "reason": None if not problems else "; ".join(problems),
        }

    examples = (load_yaml(SPEC / "compositions.yaml") or {}).get("examples") or []
    operators = (load_yaml(SPEC / "operators.yaml") or {}).get("operators") or {}
    for e in examples:
        problems = []
        chain = e.get("chain") or []
        if not chain or not all(op in OPS for op in chain):
            problems.append("invalid chain")
        elif not all(op in operators for op in chain):
            problems.append("chain uses an operator absent from operators.yaml")
        if e.get("formula") not in formulas:
            problems.append(f"formula {e.get('formula')} absent from model.tex")
        src = ROOT / (e.get("source") or "")
        if not src.exists():
            problems.append(f"missing source {e.get('source')}")
        elif chain:
            # The declaring document must actually contain the chain, or the
            # row is pointing at a file that does not say what it claims.
            declared = "`[" + ", ".join(chain) + "]`"
            if declared not in src.read_text():
                problems.append(f"{e.get('source')} does not declare {declared}")
        rows[e["id"]] = {
            "id": e["id"],
            "layer": "applications",
            "chain": chain,
            "invariant": e.get("axiom"),
            "witness": e.get("source"),
            "verified": not problems,
            "refused": False,
            "evidence": 4 if not problems else 2,
            "reason": None if not problems else "; ".join(problems),
        }

    # --- alignment families ---
    align = load_yaml(SPEC / "alignment.yaml") or {}
    for fam in align.get("families") or []:
        problems = []
        if fam.get("formula") not in formulas:
            problems.append(f"formula {fam.get('formula')} absent")
        doc = ROOT / (fam.get("document") or "")
        if not doc.exists():
            problems.append(f"missing document {fam.get('document')}")
        else:
            text = doc.read_text()
            if f"`{fam['formula']}`" not in text:
                problems.append(f"document does not cite {fam['formula']}")
        rows[f"ALIGN-{fam['name'].upper()}"] = {
            "id": f"ALIGN-{fam['name'].upper()}",
            "layer": "alignment",
            "chain": fam.get("chain"),
            "invariant": fam.get("invariant"),
            "witness": fam.get("document"),
            "verified": not problems,
            "refused": False,
            "evidence": 4 if not problems else 2,
            "reason": None if not problems else "; ".join(problems),
        }

    # --- D&D alignment cells (nine rows) -----------------------------------
    dnd_path = ROOT / "alignment" / "dnd.yaml"
    dnd_doc = ROOT / "alignment" / "dnd.md"
    dnd = load_yaml(dnd_path) or {}
    operators = (load_yaml(SPEC / "operators.yaml") or {}).get("operators") or {}
    for cell, spec_cell in (dnd.get("cells") or {}).items():
        problems = []
        chain = spec_cell.get("chain") or []
        if chain:
            unknown = [op for op in chain if op not in operators]
            if unknown:
                problems.append(f"unknown operators: {', '.join(unknown)}")
        elif cell != "TN":
            problems.append("empty chain outside the TN identity cell")
        if spec_cell.get("law") not in (-1, 0, 1):
            problems.append(f"law must be -1/0/+1, got {spec_cell.get('law')!r}")
        if spec_cell.get("good") not in (-1, 0, 1):
            problems.append(f"good must be -1/0/+1, got {spec_cell.get('good')!r}")
        if not dnd_doc.exists():
            problems.append("missing alignment/dnd.md")
        elif f"`{cell}`" not in dnd_doc.read_text():
            problems.append(f"alignment/dnd.md does not name cell {cell}")
        rows[f"ALIGN-{cell}"] = {
            "id": f"ALIGN-{cell}",
            "layer": "alignment",
            "chain": chain,
            "invariant": f"DND({cell}) law={spec_cell.get('law')} good={spec_cell.get('good')}",
            "witness": "alignment/dnd.yaml",
            "verified": not problems,
            "refused": False,
            "evidence": 4 if not problems else 2,
            "reason": None if not problems else "; ".join(problems),
        }


    # --- REPLICATOR: named rows over the derived-combinator layer -----------
    #
    # The derived layer already exists as formulas F-101..F-120, but a reader
    # cannot address it by name: nothing is called `REPLICATOR` or `RG`. This
    # family makes the derived entities first-class rows, the same way ALIGN-*,
    # EXEC-* and LAYER-* make their subjects addressable.
    #
    # Each row cites the F-id it formalises and the Lean declaration that backs
    # it, so the name resolves to a formula and the formula resolves to a proof.
    # Evidence is derived from whether that declaration is really present — a row
    # here cannot be greener than the proof it points at.
    for name, fid, lean in REPLICATOR_ROWS:
        declared = lean_declares(lean) if lean else False
        problems = []
        if fid not in formulas:
            problems.append(f"{fid} absent from model.tex")
        if lean and not declared:
            problems.append(f"witness '{lean}' not declared in metamathematics/lean/*.lean")
        rows[f"REPLICATOR-{name}"] = {
            "id": f"REPLICATOR-{name}",
            "layer": "derived",
            "chain": None,
            "invariant": f"derived combinator {name} (cites {fid})",
            "witness": lean or "metamathematics/lean/Derived.lean",
            # The Gate+ pass promotes on `proof`, not `witness`. Without this the
            # row is set to 4 here and then reset to 3 by that pass, which is how
            # the first run produced fifteen evidence-3 rows with resolving
            # witnesses.
            "proof": lean if declared else None,
            "verified": not problems,
            "refused": False,
            # Evidence 4 only when a real Lean declaration backs it, matching the
            # Gate+ rule the formula rows already follow.
            #
            # The row also may not be greener than the formula it cites. A named
            # row validating its own witness independently would let the formula
            # go red — a typo in PROOFS, say — while the name stayed green, which
            # is two sources of truth for one fact. The formula's evidence is the
            # authority; this row is a view of it.
            "evidence": 4 if (not problems and declared) else 3,
            "reason": (
                None if not problems and declared
                else "; ".join(problems) or "proof missing"
            ),
        }


    return rows


def main(argv) -> int:
    only = argv[0] if argv else None
    rows = build_rows()

    # --- Gate+ (schema 2) ---------------------------------------------------
    # E(c)=4  <=>  r.v != bottom  and  r.proof != bottom  and  LeanBuild = 1
    #
    # A row whose structural checks pass but which carries no Lean proof is a
    # *partial* claim: evidence 3, reason "proof missing". It stays admissible
    # (Gate+ permits r.e != bottom) and shows as a red badge in the README.
    # Only a row with a real proof reaches evidence 4.
    lean = rows.get("LEAN-BUILD") or {}
    lean_ok = bool(lean.get("verified"))

    for key, row in rows.items():
        row.setdefault("value", None)
        row.setdefault("proof", None)
        if not row.get("verified"):
            continue
        if lean_ok and row.get("proof"):
            row["evidence"] = 4
        else:
            row["evidence"] = 3
            if not row.get("reason"):
                row["reason"] = "proof missing"

    for row in rows.values():
        if row.get("evidence") == 4 and not row.get("proof"):
            row["evidence"] = 3
            row["reason"] = row.get("reason") or "proof missing"

    # A named row is a view of its formula, not a second opinion.
    #
    # This must run *after* the Gate+ promotion above, not inside `build_rows`:
    # promotion re-sets evidence from `proof`, so a clamp applied earlier is
    # simply overwritten. Verified by injecting a typo into F-113's PROOFS entry
    # and watching the named row stay green while the formula went red.
    for name, fid, _lean in REPLICATOR_ROWS:
        row = rows.get(f"REPLICATOR-{name}")
        cited = rows.get(fid)
        if row is None or cited is None:
            continue
        if cited["evidence"] < row["evidence"]:
            row["evidence"] = cited["evidence"]
            row["reason"] = (
                f"cites {fid}, which is at evidence {cited['evidence']}"
                + (f": {cited['reason']}" if cited.get("reason") else "")
            )

    table = {
        "schema": 2,
        "object": "D",
        "formula": "F-001",
        "rows": rows,
        "gate": all(
            r.get("verified")
            or r["value"] is not None
            or r.get("reason") is not None
            for r in rows.values()
        ),
        "gate_plus": all(
            (r.get("verified") or r["value"] is not None or r.get("reason") is not None)
            and (r.get("evidence") != 4 or r.get("proof") is not None)
            for r in rows.values()
        ),
        "no_silent_defaults": all(
            r.get("reason") for r in rows.values() if not r.get("verified")
        ),
        "all_measured": all(r.get("evidence") == 4 for r in rows.values()),
        "lean_build": 1 if lean_ok else 0,
        "refused_count": sum(1 for r in rows.values() if r.get("refused")),
        "failed_count": sum(
            1 for r in rows.values() if not r.get("verified") and not r.get("refused")
        ),
        "evidence_histogram": {},
    }
    for r in rows.values():
        key = str(r.get("evidence"))
        table["evidence_histogram"][key] = table["evidence_histogram"].get(key, 0) + 1

    GATES.parent.mkdir(parents=True, exist_ok=True)
    GATES.write_text(json.dumps(table, indent=2, sort_keys=True) + "\n")

    if only:
        row = rows.get(only)
        if row is None:
            print(f"no gate row for {only}", file=sys.stderr)
            return 1
        print(json.dumps({only: row}, indent=2, sort_keys=True))
        return 0 if row["verified"] else 1

    unverified = {k: v for k, v in rows.items() if not v["verified"]}
    print(f"rows: {len(rows)}  measured: {len(rows) - len(unverified)}  unverified: {len(unverified)}")
    print(f"gate: {table['gate']}  no_silent_defaults: {table['no_silent_defaults']}")
    print(f"evidence histogram: {dict(sorted(table['evidence_histogram'].items()))}")
    if unverified:
        print("\nunverified rows:", file=sys.stderr)
        for k, v in sorted(unverified.items()):
            print(f"  {k:<24} E={v['evidence']}  {v['reason']}", file=sys.stderr)
    return 0 if table["gate"] else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
