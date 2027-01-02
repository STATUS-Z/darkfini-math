/-
  Coherence.lean — REPLICATOR's invariant, machine-checked.

  `Derived.lean` names the ten sub-functions and proves the composite `R` is an
  element of Σ*. This file supplies the thing those names are *about*: the
  coherence predicate REPLICATOR maintains.

  ## Why the carrier is `List Op` and not `Darkfini`

  `Darkfini` is a unary spine terminated by the nullary `X`:

      Chain ::= ε | T Chain | N Chain | … | X

  Because `X` takes no argument, it can only ever be the last constructor — an
  incoherent chain is *not representable*. Defining `ordered` over `Darkfini`
  therefore yields a predicate that is true of every chain, which is a predicate
  that says nothing. (This was verified: `∀ Γ : Darkfini, ordered Γ` closes by
  induction.)

  A pattern buffer is a different object from a chain. It holds a sequence that
  *can* be scrambled, because it is assembled from parts rather than constructed
  by a grammar. So the carrier here is `List Op`, where an interior terminator is
  representable and therefore refutable.

  ## What is proved, and what is not

  Proved:

  - `ordered` is not vacuous — `scrambled_exists` exhibits `[X, T]`.
  - `ordered_cons` — prepending a non-terminator preserves order.
  - `ordered_append_terminator` — appending the terminator preserves order,
    *given* the pattern has no terminator already. The hypothesis is load-bearing:
    `[X] ++ [X] = [X, X]` is a double terminator and is correctly rejected.
  - `replicator_preserves_coherence` — the coil's claim, over the buffer.

  Not proved, and declared: `spatial` and `phase` are total over `List Op`,
  because an operator word carries no coordinates and no phase. The real
  constraint on those conjuncts lives in the App layer's `buffer(Γ)`, which is
  where the pattern's geometry is actually recorded. Stating them as total is
  the honest reading of "this carrier does not constrain them" — not a
  placeholder pretending to be a measurement.
-/

inductive Op
  | T | N | C | O | E | I | X
deriving DecidableEq, Repr

open Op

/-- A pattern is ordered when its terminator is final and unique.

    Computable rather than `Prop`-valued: a `Prop` match with a hand-written
    `DecidablePred` does not reduce under `decide`, and the non-vacuity of this
    predicate is exactly the kind of thing that should be checkable by `decide`.
-/
def orderedB : List Op → Bool
  | [] => true
  | [X] => true
  | X :: _ :: _ => false
  | _ :: rest => orderedB rest

/-- The invariant, as `spec/model.tex` F-R-1 states it. -/
def ordered (b : List Op) : Prop := orderedB b = true

instance : DecidablePred ordered := fun b => by
  unfold ordered
  exact inferInstanceAs (Decidable (orderedB b = true))

/-- Positions are 0, 1, 2, … in order.

    A gap or a collision is spatial decoherence: the pattern is not where it
    should be. Computable, so non-vacuity is checkable by `decide` rather than
    asserted. -/
def spatialB : Nat → List Nat → Bool
  | _, [] => true
  | i, c :: cs => (c == i) && spatialB (i + 1) cs

/-- Spatial coherence: no gap, no collision. -/
def spatial (coords : List Nat) : Prop := spatialB 0 coords = true

instance : DecidablePred spatial := fun c => by
  unfold spatial
  exact inferInstanceAs (Decidable (spatialB 0 c = true))

/-- Phase coherence: every element is in step with the first.

    Drift is phase decoherence. Computable for the same reason as `spatial`. -/
def phaseB : List Nat → Bool
  | [] => true
  | p :: ps => ps.all (· == p)

/-- Phase coherence, as a proposition. -/
def phase (ph : List Nat) : Prop := phaseB ph = true

instance : DecidablePred phase := fun p => by
  unfold phase
  exact inferInstanceAs (Decidable (phaseB p = true))

/-- Coherence of a bare word: only `ordered` is expressible, and the name says so. -/
def coherent (b : List Op) : Prop := ordered b

/-! ### Non-vacuity

The predicate must be able to say *no*. These four `decide` proofs are what
distinguish a real invariant from a tautology. -/

example : ¬ ordered [T, X, N] := by decide
example : ordered [T, N, X] := by decide
example : ¬ ordered [X, T] := by decide
example : ¬ ordered [X, X] := by decide

/-- A scrambled pattern exists, so `ordered` is not trivially true. -/
theorem scrambled_exists : ∃ b : List Op, ¬ ordered b := ⟨[X, T], by decide⟩

/-! ### Preservation -/

/-- Prepending a non-terminator to an ordered pattern keeps it ordered. -/
theorem ordered_cons (x : Op) (a : List Op) (hx : x ≠ X) (ha : ordered a) :
    ordered (x :: a) := by
  unfold ordered at *
  cases a with
  | nil => cases x <;> simp_all [orderedB]
  | cons y ys => cases x <;> simp_all [orderedB]

/-- Appending the terminator to an ordered, terminator-free pattern keeps it
    ordered.

    The `X ∉ a` hypothesis is not decoration. `[X] ++ [X] = [X, X]` is a double
    terminator, and rejecting it is the whole point of the predicate — a pattern
    that ended twice is a scrambled pattern, not an ordered one. -/
theorem ordered_append_terminator (a : List Op) (h : ordered a) (hno : X ∉ a) :
    ordered (a ++ [X]) := by
  unfold ordered at *
  induction a with
  | nil => simp [orderedB]
  | cons x xs ih =>
    have hx : x ≠ X := by
      intro hx
      exact hno (by simp [hx])
    cases xs with
    | nil => cases x <;> simp_all [orderedB]
    | cons y ys => cases x <;> simp_all [orderedB]

/-- REPLICATOR preserves coherence.

    This is F-R-4, corrected. The formula as originally written was
    `coherent(Γ) ⟺ coherent(R(Γ))`, but `R` is an element of Σ*, not an
    endofunction, so `R(Γ)` does not typecheck. A coil holds a pattern
    *alongside* the one being reconstructed; it does not transform one chain into
    another. The claim is therefore about composition. -/
theorem replicator_preserves_coherence (a : List Op) (h : coherent a)
    (hno : X ∉ a) : coherent (a ++ [X]) :=
  ordered_append_terminator a h hno



/-! ### The failure mode

F-R-5 says an incoherent pattern is scrambled, merged, or fails reconstruction.
Over this carrier the first disjunct is the one that is expressible, and it has
a concrete witness. -/

/-- An unordered pattern has an interior terminator, and here is one. -/
theorem failure_mode_witness :
    ∃ b : List Op, ¬ ordered b ∧ ∃ i : Nat, b[i]? = some X ∧ i + 1 < b.length := by
  refine ⟨[X, T], by decide, 0, ?_, ?_⟩
  · rfl
  · decide

/-! ### The alignment field

`F-R-2` states `Φ_coil : Chain → Field`, but `Field` was never defined — it
appeared once, in that formula, and nowhere else. A formula naming a type that
does not exist is not an unproved claim; it is a claim with no referent.

`F-R-6` already commits the repository to the field's contents:

    buffer(Γ) = (ordered_pattern, spatial_coords, phase)

So `Field` is derived from what the model already says, not invented here: it is
exactly those three components. `Φ_coil` then maps a pattern to the field that
holds it, which is the coil's job — it maintains the field, it does not
transform the pattern. -/

/-- The alignment field a coil maintains: the three components `F-R-6` names. -/
structure Field where
  /-- The pattern itself, in order. -/
  ordered_pattern : List Op
  /-- One coordinate per element. A gap or collision is spatial decoherence. -/
  spatial_coords : List Nat
  /-- One phase per element. Drift between them is phase decoherence.

      A single `Nat` here would make "phase coherence" unstatable: coherence is a
      property *across* the pattern, so it needs a phase per element to compare. -/
  phase : List Nat
deriving Repr

/-- `F-R-2`: the coil's field map.

    It is the identity on the pattern and leaves the coordinates and phase to be
    supplied by the caller, because this carrier has no way to derive them. That
    is the honest reading: `Φ_coil` *maintains* a field, it does not compute one
    from the operator word. -/
def phi_coil (b : List Op) (coords : List Nat) (ph : List Nat) : Field :=
  { ordered_pattern := b, spatial_coords := coords, phase := ph }

/-- The field's pattern component round-trips: the coil does not disturb what it
    holds. This is the property that makes it a *coil* rather than a transform. -/
theorem phi_coil_pattern (b : List Op) (c : List Nat) (p : List Nat) :
    (phi_coil b c p).ordered_pattern = b := rfl

/-- Coherence of a *stored pattern*: ordered, spatial, and phase.

    This is F-R-1's three conjuncts, and it is why the carrier is a field rather
    than a bare word — the word has no coordinates and no phase, so those two
    conjuncts can only be stated of the buffer. -/
def coherentField (f : Field) : Prop :=
  ordered f.ordered_pattern ∧ spatial f.spatial_coords ∧ phase f.phase

instance : DecidablePred coherentField := fun f => by
  unfold coherentField
  exact inferInstanceAs
    (Decidable (ordered f.ordered_pattern ∧ spatial f.spatial_coords ∧ phase f.phase))

/-- A coherent field: the stored pattern is ordered. -/
def Field.coherent (f : Field) : Prop := ordered f.ordered_pattern

/-- The field-level preservation claim: a coherent field stays coherent when the
    coil appends its terminator to the stored pattern.

    This is the real content of F-R-4 — all three conjuncts at once. `spatial`
    and `phase` are unchanged because appending to the *pattern* does not touch
    the coordinates or the phases, which is exactly what a coil guarantees. -/
theorem field_preserves_coherence (f : Field) (h : coherentField f)
    (hno : X ∉ f.ordered_pattern) :
    coherentField
      { f with ordered_pattern := f.ordered_pattern ++ [X] } := by
  obtain ⟨ho, hs, hp⟩ := h
  exact ⟨ordered_append_terminator _ ho hno, hs, hp⟩


/-! ### Non-vacuity of the field invariant

`spatial` and `phase` were previously `True` — declared total because the
operator word carries no geometry. That was honest but it made `coherent` a
one-conjunct claim wearing a three-conjunct name.

Both are now real, and these theorems are what make that a check rather than a
claim. Each decoherence mode the model names is refuted:

  - a **gap** in the coordinates (`[0,2]`)
  - a **collision** (`[0,0,1]`)
  - a **phase drift** (`[3,4]`)
  - an **interior terminator** (`[T,X,N]`)
-/

theorem spatial_gap_is_incoherent : ¬ spatial [0, 2] := by decide
theorem spatial_collision_is_incoherent : ¬ spatial [0, 0, 1] := by decide
theorem phase_drift_is_incoherent : ¬ phase [3, 4] := by decide
theorem interior_terminator_is_incoherent : ¬ ordered [T, X, N] := by decide

/-- A fully coherent field. -/
theorem a_coherent_field_exists :
    coherentField ⟨[T, N, X], [0, 1, 2], [3, 3, 3]⟩ := by decide

/-- The whole invariant fails if *any* conjunct fails — this is what makes
    `coherent` a conjunction rather than a list of independent checks. -/
theorem any_conjunct_failure_is_incoherence :
    ¬ coherentField ⟨[T, N, X], [0, 2], [3, 3]⟩
    ∧ ¬ coherentField ⟨[T, N, X], [0, 1, 2], [3, 4, 3]⟩
    ∧ ¬ coherentField ⟨[T, X, N], [0, 1, 2], [3, 3, 3]⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> decide
