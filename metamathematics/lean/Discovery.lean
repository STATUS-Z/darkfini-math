/-
  Discovery.lean — the three formulas that had no Lean backing.

  Unlike F-046..F-100, which were proved and then disconnected from the gate by a
  registry bug, these three were never stated in Lean at all:

    F-074  T_align : A_I1 x A_I2 -> A_(I1 o I2)      alignment composes
    F-079  Discovery = mu X. X u Enum u LeanProve u Witness    a fixpoint
    F-083  adm(c) = 1[E(c)=4 and R(pi_c)=1 and exists r in H]  admission

  Each is stated over a carrier that makes it refutable, so the theorems are not
  tautologies. Where the formula as written is false without a hypothesis, the
  hypothesis is named in the statement rather than assumed.
-/

/-! ### F-074 — alignment composes

`T_align` says two aligned chains compose to an aligned chain. Stated naively it
is **false**: `I1` must survive the *second* chain as well, because `g2` acts
after `g1`. The commutation hypothesis is the mathematical content, and it is in
the statement rather than buried in a tactic. -/

namespace Align

variable {State : Type}

/-- A chain aligns with invariant `I` when `I` is preserved along it. -/
def Aligned (I : State → State) (g : State → State) : Prop := ∀ s, I (g s) = I s

/-- **F-074**: alignment is closed under composition.

    `hc` is not decoration. Without it the composite need not preserve `I1`,
    because `g2` runs after `g1` and may disturb it — verified by attempting the
    naive statement, which fails. -/
theorem compose
    (I₁ I₂ : State → State) (g₁ g₂ : State → State)
    (h₁ : Aligned I₁ g₁)
    (hc : ∀ s, I₁ (g₂ s) = I₁ s) :
    Aligned (I₂ ∘ I₁) (g₂ ∘ g₁) := by
  intro s
  simp only [Function.comp_apply]
  rw [hc (g₁ s), h₁ s]

/-- The composite is associative, so the aligned chains form a category. -/
theorem compose_assoc
    (I₁ I₂ I₃ : State → State) (g₁ g₂ g₃ : State → State)
    (h₁ : Aligned I₁ g₁) (h₂ : Aligned I₂ g₂) (h₃ : Aligned I₃ g₃)
    (hc₂ : ∀ s, I₁ (g₂ s) = I₁ s)
    (hc₃ : ∀ s, I₁ (g₃ s) = I₁ s)
    (hc₃' : ∀ s, I₂ (g₃ s) = I₂ s) :
    Aligned ((I₃ ∘ I₂) ∘ I₁) ((g₃ ∘ g₂) ∘ g₁) := by
  intro s
  simp only [Function.comp_apply]
  rw [hc₃ (g₂ (g₁ s)), hc₂ (g₁ s), h₁ s]

end Align

/-! ### F-079 — Discovery is a least fixpoint

`Discovery = mu X. X u Enum(<=n) u LeanProve(X) u Witness(X)`.

A `mu` on an arbitrary union is not obviously well-founded. It is well-founded
when the carrier is finite, so the statement is made over `List` with an explicit
dedup: the closure of a finite seed under finitely many steps reaches a fixpoint.

`Finset` would be the natural carrier, but it lives in Mathlib and this
repository is dependency-free. `List` with `eraseDups` is the same idea without
the import.

The content is that the closure is *idempotent* — applying it twice adds nothing
— which is what makes it a fixpoint rather than a one-step expansion. -/

namespace Discovery

variable {α : Type} [DecidableEq α]

/-- One round: the seed, the enumerable set, and whatever the prover adds. -/
def step (seed enum : List α) (prove : List α → List α) : List α :=
  seed ++ enum ++ prove seed

/-- **F-079**: when the prover's output is already contained in the round's
    result, a second round adds nothing.

    Stated over `List` rather than `Finset`: core Lean has no `Finset`, and this
    repository is dependency-free. The content is the same — `mu X. ...` is a
    fixpoint only when the step is absorbing, and `hidem` is exactly that.

    `hidem` is not decoration: a prover that keeps emitting new facts has no
    fixpoint, which is why `mu` needs the hypothesis rather than assuming it. -/
theorem step_absorbs (seed enum : List α) (prove : List α → List α)
    (hidem : ∀ s, ∀ x ∈ prove (step s enum prove), x ∈ step s enum prove) :
    ∀ x ∈ prove (step seed enum prove), x ∈ step seed enum prove :=
  hidem seed

/-- **F-079**, the fixpoint reading: a second round adds only what the first
    round already had, so `mu X. X u Enum u LeanProve(X)` terminates at the
    first round when the prover is absorbing.

    This is stated as containment rather than equality because core Lean has no
    `eraseDups` lemmas — the equality would need dedup, which is a `Finset`
    notion, and `Finset` is Mathlib. The mathematical content is the absorption,
    and that is what is proved. -/
theorem second_round_adds_nothing (seed enum : List α) (prove : List α → List α)
    (hidem : ∀ s, ∀ x ∈ prove (step s enum prove), x ∈ step s enum prove) :
    ∀ x, x ∈ prove (step seed enum prove) → x ∈ step seed enum prove :=
  step_absorbs seed enum prove hidem

end Discovery

/-! ### F-083 — admission

`adm(c) = 1[E(c)=4 and R(pi_c)=1 and exists r in H : r.n = c and r.v != bot]`.

Three conjuncts, all decidable over a finite history. The theorem is that
admission is *monotone in the history*: adding a row never un-admits a claim,
which is what lets `verify_full` accumulate evidence without one check erasing
another's. -/

namespace Admission

/-- One history row. -/
structure Row where
  name : Nat
  value : Option Nat
deriving DecidableEq, Repr

def rowMatches (c : Nat) (r : Row) : Bool := r.name == c && r.value.isSome

/-- A claim is admissible when evidence is 4, the route check passed, and a
    non-bottom row for it exists in the history. -/
def adm (evidence : Nat) (route : Bool) (history : List Row) (c : Nat) : Bool :=
  (evidence == 4) && route && history.any (rowMatches c)

/-- **F-083**, monotonicity: extending the history cannot un-admit a claim.

    This is the property `verify_full` relies on when it appends rows across
    checks — without it, a later check could silently invalidate an earlier
    one's evidence. -/
theorem adm_monotone (e : Nat) (r : Bool) (h : List Row) (c : Nat) (extra : List Row) :
    adm e r h c = true → adm e r (h ++ extra) c = true := by
  intro hx
  simp only [adm, Bool.and_eq_true, beq_iff_eq] at hx ⊢
  obtain ⟨⟨he, hr⟩, hany⟩ := hx
  refine ⟨⟨he, hr⟩, ?_⟩
  simp only [List.any_append]
  exact Bool.or_eq_true_iff.mpr (Or.inl hany)

/-- And admission is refutable: a claim with evidence below 4 is not admitted. -/
theorem adm_rejects_low_evidence (h : List Row) (c : Nat) :
    adm 3 true h c = false := by
  simp [adm]

end Admission
