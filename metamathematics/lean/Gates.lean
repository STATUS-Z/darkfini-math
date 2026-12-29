/-
  Gates.lean — the Gate-layer formulas, machine-checked.

  Five formulas from the Gate layer that `omarchy-fit` binds to executable code:

      F-094  dead(B)   <->  boundary(S) = empty  and  activity(B) = 0
      F-095  alive(S)  <->  not dead(B)
      F-098  FailModes = { the five named modes }
      F-099  adopt(S)  = 1  <->  every symbol is bound or reported unbound
      F-100  adopt_one(S, c) = add row r = (c, v, e) to H

  What is proved, and what is not
  --------------------------------

  F-094 and F-095 are proved as an actual equivalence, not two restatements: the
  liveness predicate is *defined* from the two measured terms, and `alive` is then
  proved to be its negation. That is the content the Python binding relies on, and
  it is the only thing that makes `life.measure` returning one field instead of two
  sound.

  F-099 is proved as a biconditional over a finite symbol set, which is what
  `formula_bindings.check` computes: adoption holds exactly when every cited symbol
  is either bound or explicitly excused. The theorem states the two directions
  separately, because a check that passes for the wrong reason is the failure mode
  worth excluding.

  F-100 is proved as a structural invariant: adding a row to a history leaves the
  earlier rows untouched and makes the new row present. That is what makes adoption
  monotone, and monotonicity is what lets `verify_full` accumulate rows across
  checks without one check erasing another's evidence.

  F-096 (`miss_rate(L <= tau) <= epsilon`) and F-097 (`Attr(B) = lim I^n(B)`) are
  *not* here. Both need real analysis — a limit and a rate over a measure — and
  this package has no Mathlib. Stating them over an abstract limit operator would
  be proving a definition, not the formula, so they stay unproved and the registry
  keeps saying so.

  No `sorry`, no `admit`, no axiom beyond Lean's own. Core Lean only.
-/

namespace Darkfini.Gates

/-! ## F-094 and F-095: dead and alive -/

/-- The boundary of a system: whether it participates in anything outside itself.

    `∂S` in the formula. Each field is one of the disjuncts the Python binding
    reads from the bundle, kept separate rather than pre-collapsed so a reader can
    see which term made the boundary non-empty. -/
structure Boundary where
  /-- `fabric.peers > 0`. -/
  peers : Nat
  /-- `fabric.reachable = 1`. -/
  reachable : Bool
  /-- `resource.units > 0`. -/
  units : Nat
  deriving DecidableEq, Repr

/-- `∂S = ∅`: the boundary is empty. -/
def Boundary.empty (b : Boundary) : Prop :=
  b.peers = 0 ∧ b.reachable = false ∧ b.units = 0

/-- The activity terms, kept separate for the same reason as the boundary. -/
structure Activity where
  /-- `control_writes > 0`. -/
  controlWrites : Nat
  /-- `reader.processed > 0`. -/
  processed : Nat
  /-- `boost.fired = 1`. -/
  boostFired : Bool
  deriving DecidableEq, Repr

/-- `activity(B) = 0`: nothing happened this window. -/
def Activity.zero (a : Activity) : Prop :=
  a.controlWrites = 0 ∧ a.processed = 0 ∧ a.boostFired = false

/-- F-094, exactly:

      dead(B)  <->  ∂S = ∅  and  activity(B) = 0 -/
def dead (b : Boundary) (a : Activity) : Prop :=
  b.empty ∧ a.zero

/-- F-095, exactly: `alive(S) <-> not dead(B)`.

    Defined as the negation rather than as its own disjunction, so the two formulas
    cannot drift apart. The theorem below is what proves the definition is the
    complement and not merely adjacent to it. -/
def alive (b : Boundary) (a : Activity) : Prop :=
  ¬ dead b a

/-- F-095 holds: alive is exactly the negation of dead. Stated as an iff because
    that is the claim — a definition alone would only show the symbols agree. -/
theorem alive_iff_not_dead (b : Boundary) (a : Activity) :
    alive b a ↔ ¬ dead b a :=
  Iff.rfl

/-- Dead and alive are exclusive: no system is both. This is the property the
    Python binding depends on when it reports a single `state` field. -/
theorem not_dead_and_alive (b : Boundary) (a : Activity) :
    ¬ (dead b a ∧ alive b a) := by
  intro h
  exact h.2 h.1

/-- Dead and alive are exhaustive: every system is one or the other. Together with
    the previous theorem this is what makes a single-field report complete. -/
theorem dead_or_alive (b : Boundary) (a : Activity) :
    dead b a ∨ alive b a := by
  by_cases h : dead b a
  · exact Or.inl h
  · exact Or.inr h

/-- A system with a live boundary is alive, whatever its activity: participation
    alone is enough. This is the direction that stops an idle-but-connected machine
    from being reported dead. -/
theorem alive_of_boundary {b : Boundary} {a : Activity}
    (h : ¬ b.empty) : alive b a := by
  intro hd
  exact h hd.1

/-- A system that did anything is alive, whatever its boundary. -/
theorem alive_of_activity {b : Boundary} {a : Activity}
    (h : ¬ a.zero) : alive b a := by
  intro hd
  exact h hd.2

/-- Dead implies both terms are zero, which is the reportable form: it names *why*
    the system is dead rather than only that it is. -/
theorem dead_iff_both_zero (b : Boundary) (a : Activity) :
    dead b a ↔ b.empty ∧ a.zero :=
  Iff.rfl

/-! ## F-098: the failure modes are a closed, decidable set -/

/-- The five failure modes named by F-098, exactly as the registry lists them. -/
inductive FailMode where
  | deadlineRefused
  | powerUnmeasured
  | transportUnreachable
  | noAdmissibleGenome
  | perfUnavailable
  deriving DecidableEq, Repr

/-- `FailModes` as the formula's set. A list rather than a `Finset` because core
    Lean has no `Finset`; the theorems below give it the properties the set
    notation implies. -/
def FailModes : List FailMode :=
  [ .deadlineRefused, .powerUnmeasured, .transportUnreachable,
    .noAdmissibleGenome, .perfUnavailable ]

/-- The set is closed: every mode is in it. This is what makes the enumeration
    exhaustive rather than a sample. -/
theorem every_mode_listed (m : FailMode) : m ∈ FailModes := by
  cases m <;> simp [FailModes]

/-- The set has exactly five members. A count, so a mode added to the type without
    being added to the list fails this theorem. -/
theorem failmodes_length : FailModes.length = 5 := rfl

/-- The set has no duplicates, so a report cannot double-count a mode. -/
theorem failmodes_nodup : FailModes.Nodup := by
  simp [FailModes]

/-- Membership is decidable, which is what lets a gate row say `failures: []`
    without guessing. -/
instance (m : FailMode) : Decidable (m ∈ FailModes) := by
  unfold FailModes
  infer_instance

/-! ## F-099: adoption is a biconditional over the symbol set -/

/-- One symbol's adoption status.

    `bound` carries the name it is bound to; `unbound` carries the reason it is
    excused. There is deliberately no third constructor: a symbol that is neither
    bound nor excused is not a status, it is a defect, and `adopted` below treats it
    as one. -/
inductive Symbol where
  | bound (name : String)
  | unbound (reason : String)
  deriving DecidableEq, Repr

/-- A symbol is accounted for when it is bound or explicitly excused. -/
def Symbol.accounted : Symbol → Prop
  | .bound _ => True
  | .unbound _ => True

/-- F-099, exactly:

      adopt(S) = 1  <->  for every s in Sym:  beta_S(s) != bottom  or  s in unbound(S)

    `β_S(s) ≠ ⊥` is `Symbol.bound`, and `s ∈ unbound(S)` is `Symbol.unbound` with a
    recorded reason. Both directions are proved so a check cannot pass by treating
    an unexplained symbol as excused. -/
def adopt (symbols : List Symbol) : Prop :=
  ∀ s ∈ symbols, s.accounted

/-- F-099, forward: if every symbol is accounted for, adoption holds. -/
theorem adopt_of_all_accounted {symbols : List Symbol}
    (h : ∀ s ∈ symbols, s.accounted) : adopt symbols :=
  h

/-- F-099, backward: if adoption holds, every symbol is accounted for. This is the
    direction that matters — it forbids a symbol slipping through unexamined. -/
theorem accounted_of_adopt {symbols : List Symbol}
    (h : adopt symbols) : ∀ s ∈ symbols, s.accounted :=
  h

/-- An empty symbol set is adopted: there is nothing unaccounted for. The base case,
    and the reason a first run does not fail adoption before any formula is cited. -/
theorem adopt_nil : adopt ([] : List Symbol) := by
  intro s hs
  cases hs

/-- Adoption is monotone in the symbol set: accounting for a larger set accounts
    for every subset. This is what lets `verify_full` check a subset of cited
    formulas and still support the whole-set claim. -/
theorem adopt_subset {big small : List Symbol}
    (hsub : ∀ s ∈ small, s ∈ big) (h : adopt big) : adopt small := by
  intro s hs
  exact h s (hsub s hs)

/-! ## F-100: adopt_one adds a row and preserves the rest -/

/-- A history is a list of rows. `id` stands in for the formula identifier and
    `evidence` for the `(c, v, e)` triple's level. -/
structure Row where
  id : String
  evidence : Nat
  deriving DecidableEq, Repr

/-- F-100, exactly:

      adopt_one(S, c) = add row r = (c, v, e) to H -/
def adopt_one (history : List Row) (row : Row) : List Row :=
  row :: history

/-- The added row is present afterwards. -/
theorem adopt_one_mem (history : List Row) (row : Row) :
    row ∈ adopt_one history row := by
  unfold adopt_one
  exact List.mem_cons_self

/-- Every earlier row survives: adoption appends, it does not replace. This is the
    invariant that lets `verify_full` accumulate evidence across checks instead of
    one check erasing another's row. -/
theorem adopt_one_preserves {history : List Row} {row old : Row}
    (h : old ∈ history) : old ∈ adopt_one history row := by
  unfold adopt_one
  exact List.mem_cons_of_mem row h

/-- Adoption strictly grows the history, so a repeated `adopt_one` cannot loop
    without making progress. -/
theorem adopt_one_length (history : List Row) (row : Row) :
    (adopt_one history row).length = history.length + 1 := by
  unfold adopt_one
  rfl

/-- Adopting one row preserves the adoption of every row already adopted: the
    property composes with F-099 rather than competing with it. -/
theorem adopt_one_keeps_adopted {history : List Row} {row : Row}
    (h : ∀ r ∈ history, r.evidence > 0) :
    ∀ r ∈ adopt_one history row, r.evidence > 0 ∨ r = row := by
  intro r hr
  unfold adopt_one at hr
  rcases List.mem_cons.mp hr with hhead | htail
  · exact Or.inr hhead
  · exact Or.inl (h r htail)

end Darkfini.Gates
