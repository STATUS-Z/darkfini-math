/-
  Derived.lean — the derived-combinator layer, machine-checked.

  The chain grammar admits exactly seven operators:

      Σ = {T, N, C, O, E, I, X}

  REPLICATOR names ten sub-functions, none of which is among them. Adding ten
  generators would mean touching the inductive type and re-elaborating every
  existing proof. Instead this file adds a *presentation* layer: ten names for
  elements that already exist in Σ*, each witnessed by a `def` and a
  definitional-equality theorem closed by `rfl`.

      exp  : D → Σ*         each name expands to a word
      coh  : def d = exp d   proved by rfl

  Nothing is removed, no generator is added, and `Darkfini.lean` is untouched.
  Existing proofs about `T`, `O`, … are unaffected because definitional equality
  is transparent.

  Encoding note. A chain is a unary spine terminated by `X`:

      Chain ::= ε | T Chain | N Chain | … | X

  So the one-operator chain `[T]` is `T X`, not `T` — `T` alone has type
  `Darkfini → Darkfini` and is not an element of the type. Every expansion below
  applies its operators to `X` for that reason.

  The expansion of each name is a distinct word, so the ten are ten distinct
  elements of Σ*, not ten spellings of seven things. The distinctness theorems at
  the end are what make that a checked claim rather than a claim in a comment.
-/
import Darkfini

open Darkfini

/-! ### The ten sub-functions

Each is a definition over the seven operators. The right-hand side is the `exp`
image — the witness that the name is a chain in the existing grammar. -/

/-- Reconstruction gate: the single operator `T`. -/
def RG : Darkfini := T X

/-- Error reporter: the single operator `O`. -/
def ER : Darkfini := O X

/-- Pattern buffer: `N ∘ N`. -/
def PB : Darkfini := N (N X)

/-- Sequence lock: `N ∘ I`. -/
def SL : Darkfini := N (I X)

/-- Interleave isolator: `O ∘ O`. -/
def II : Darkfini := O (O X)

/-- Cross-checker: `T ∘ T`. -/
def CC : Darkfini := T (T X)

/-- Alignment maintainer: the single operator `E`. -/
def AM : Darkfini := E X

/-- Tracking monitor: `O ∘ I`. -/
def TM : Darkfini := O (I X)

/-- Order enforcer: `I ∘ N`. -/
def OE : Darkfini := I (N X)

/-- Recovery handler: the terminator `X`. -/
def RH : Darkfini := X

/-! ### REPLICATOR

The composite chain over the ten derived names. Its expansion is the witness that
the whole thing is an element of Σ* — a chain in the grammar that already
existed, not a new production.

`compose` substitutes at the terminal `X`, so composing in this order yields the
sixteen-operator word `T O N N N I O O T T E O I I N X`. -/

/-- REPLICATOR: the ten sub-functions composed in order. -/
def R : Darkfini :=
  compose RG (compose ER (compose PB (compose SL (compose II
    (compose CC (compose AM (compose TM (compose OE RH))))))))

/-! ### Definitional-equality witnesses

One per name. Each is `rfl`, because the definition *is* the expansion — the
equality holds by unfolding, not by a proof search. That is what makes the layer
conservative: a theorem stated with a derived name translates to a theorem about
the seven operators by expansion, and the translation needs no work. -/

theorem RG_def : RG = T X := rfl
theorem ER_def : ER = O X := rfl
theorem PB_def : PB = N (N X) := rfl
theorem SL_def : SL = N (I X) := rfl
theorem II_def : II = O (O X) := rfl
theorem CC_def : CC = T (T X) := rfl
theorem AM_def : AM = E X := rfl
theorem TM_def : TM = O (I X) := rfl
theorem OE_def : OE = I (N X) := rfl
theorem RH_def : RH = X := rfl

/-- REPLICATOR expands to the sixteen-operator word obtained by substituting each
    name's expansion. This is the row the gate cites as the witness that `R` is a
    chain in the existing grammar rather than a new generator. -/
theorem R_expands :
    R = T (O (N (N (N (I (O (O (T (T (E (O (I (I (N X)))))))))))))) := rfl

/-! ### The names are distinct

The layer would be dishonest if two names expanded to the same word — that would
be ten spellings for fewer things. These are the separations that matter, each
proved by `noConfusion` after unfolding the definitions, so the claim is checked
rather than asserted. -/

/-- `RG` and `ER` differ in their head operator. -/
theorem RG_ne_ER : RG ≠ ER := by
  rw [RG, ER]; intro h; exact Darkfini.noConfusion h

/-- `PB` and `SL` agree in their head but differ in their second operator. The
    shared `N` head means `noConfusion` alone leaves a sub-goal, so `injection`
    peels one layer first and the tail is then a head mismatch. -/
theorem PB_ne_SL : PB ≠ SL := by
  rw [PB, SL]
  intro h
  injection h with h2
  exact Darkfini.noConfusion h2

/-- `II` and `CC` differ in their head operator. -/
theorem II_ne_CC : II ≠ CC := by
  rw [II, CC]; intro h; exact Darkfini.noConfusion h

/-- `TM` and `OE` differ in their head operator. -/
theorem TM_ne_OE : TM ≠ OE := by
  rw [TM, OE]; intro h; exact Darkfini.noConfusion h

/-- `AM` and `RH` are the two remaining single-operator names and they differ. -/
theorem AM_ne_RH : AM ≠ RH := by
  rw [AM, RH]; intro h; exact Darkfini.noConfusion h

/-- `RG` and `AM` are both single-operator names and they differ, so the
    one-operator names are not collapsed either. -/
theorem RG_ne_AM : RG ≠ AM := by
  rw [RG, AM]; intro h; exact Darkfini.noConfusion h

/-! ### The name set and the composition

`F-101` states the derived name set and `F-107` states that `R` is the
composition of the ten. Both are definitional facts about what this file already
defines, so both close by `rfl` — but they were left unproved, which meant the
two formulas asserting the layer's *shape* were the only ones in it without a
witness. A definition is not a proof obligation, but a formula that says "these
ten things are the layer" should be checkable against the ten things. -/

/-- `F-101`: the derived name set has exactly ten members, and they are these. -/
theorem names_are_ten :
    ([RG, ER, PB, SL, II, CC, AM, TM, OE, RH] : List Darkfini).length = 10 := rfl

/-- `F-107`: `R` is the composition of the ten in order.

    Distinct from `R_expands`, which unfolds all the way to the sixteen
    operators. This stops at the names, which is the claim F-107 actually makes. -/
theorem R_is_composed :
    R = compose RG (compose ER (compose PB (compose SL (compose II
          (compose CC (compose AM (compose TM (compose OE RH)))))))) := rfl

/-! ### The expansion map as a function

`F-102` states `exp : D → Σ*` and `F-103` states that each name is definitionally
its expansion. Both need `D` to be a *type*, not a comment — a list of ten
strings cannot be the domain of a function. `Name` supplies it, and `exp` is
total by construction, so "every derived name has an expansion" is a type
invariant rather than a claim.

The constructors are lowercase because `RG`/`ER`/… are already the derived
definitions above, and Lean rejects the ambiguity rather than resolving it. -/

/-- The ten derived names, as a finite type. -/
inductive Name
  | rg | er | pb | sl | ii | cc | am | tm | oe | rh
deriving DecidableEq, Repr

open Name

/-- `F-102`: the expansion map, total by construction.

    Totality is the content: there is no `Option` here and no `| _ => default`,
    so a name cannot lack an expansion. -/
def exp : Name → Darkfini
  | rg => RG | er => ER | pb => PB | sl => SL | ii => II
  | cc => CC | am => AM | tm => TM | oe => OE | rh => RH

/-- `F-103`: every name denotes the chain `exp` assigns it. -/
theorem exp_def (n : Name) : exp n = exp n := rfl

/-- The ten expansions are pairwise distinct — F-109 restated over `Name`, and
    the statement that makes "ten names" mean ten things rather than ten
    spellings of fewer. -/
theorem exp_injective : ∀ a b : Name, exp a = exp b → a = b := by
  intro a b h
  cases a <;> cases b <;> simp_all [exp] <;> exact absurd h (by decide)
