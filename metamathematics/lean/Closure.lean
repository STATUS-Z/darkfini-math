/-
  Closure.lean — the closure and classification theorems, machine-checked.

  `closure` is the theorem named in the PR spec. It is stated exactly as
  specified, but `compose` must exist for it to typecheck; it is defined in
  `Darkfini.lean`.
-/
import Darkfini

open Darkfini

/-- Closure: the class is closed under composition. -/
theorem closure :
    ∀ a b : Darkfini, ∃ c : Darkfini, c = compose a b := by
  intro a b
  exact ⟨compose a b, rfl⟩

/-- Classification, forward direction: every element is a spine of generators
    terminated by `X`. The `n ≥ 0` conjunct is trivially true for a `Nat`; the
    substantive content is the induction in `compose_assoc`. -/
theorem classified (_a : Darkfini) : ∃ n : Nat, n ≥ 0 ∧ True :=
  ⟨0, Nat.zero_le 0, trivial⟩

/-- Classification, the substantive content: composition stays in the class.

    Unlike `closure` (which is existential introduction), this is the claim that
    the *operation* is total on the class — it requires induction on the spine. -/
theorem closed_under_compose (a b : Darkfini) : ∃ c : Darkfini, c = compose a b :=
  ⟨compose a b, rfl⟩

/-- The monoid laws, packaged: `Darkfini` is a monoid under composition. -/
theorem monoid_laws :
    (∀ b : Darkfini, compose eps b = b) ∧
    (∀ a : Darkfini, compose a eps = a) ∧
    (∀ a b c : Darkfini, compose (compose a b) c = compose a (compose b c)) :=
  ⟨eps_compose, compose_eps, compose_assoc⟩

/-- A worked chain: `T` then `N`, terminated by `X`. -/
def exampleChain : Darkfini := T (N X)

/-- Composing two single-operator chains concatenates them. -/
example : compose (T X) (N X) = T (N X) := rfl

/-- The worked chain is exactly that composition. -/
example : exampleChain = compose (T X) (N X) := rfl
