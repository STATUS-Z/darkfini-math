/-
  Darkfini.lean — the syntax layer, machine-checked.

  A chain is encoded as a unary spine terminated by `X`. `X` is the nullary
  generator, which is exactly the chain grammar's terminal case:

      Chain ::= ε | T Chain | N Chain | ... | I Chain | X
-/

inductive Darkfini : Type
| T : Darkfini → Darkfini
| N : Darkfini → Darkfini
| C : Darkfini → Darkfini
| O : Darkfini → Darkfini
| E : Darkfini → Darkfini
| I : Darkfini → Darkfini
| X : Darkfini
deriving DecidableEq, Repr

namespace Darkfini

/-- Composition: substitute `b` for the terminal `X` of `a`.

    This is the operadic substitution of the syntax layer, and it is what the
    chain grammar's concatenation means. -/
def compose : Darkfini → Darkfini → Darkfini
  | X, b => b
  | T a, b => T (compose a b)
  | N a, b => N (compose a b)
  | C a, b => C (compose a b)
  | O a, b => O (compose a b)
  | E a, b => E (compose a b)
  | I a, b => I (compose a b)

/-- The empty chain: the grammar's `ε`, encoded as the bare terminator. -/
def eps : Darkfini := X

/-- Left unit: composing the empty chain with `b` is `b`. -/
theorem eps_compose (b : Darkfini) : compose eps b = b := rfl

/-- Right unit: composing `a` with the empty chain is `a`. -/
theorem compose_eps (a : Darkfini) : compose a eps = a := by
  induction a with
  | X => rfl
  | T a ih => simp [compose, ih]
  | N a ih => simp [compose, ih]
  | C a ih => simp [compose, ih]
  | O a ih => simp [compose, ih]
  | E a ih => simp [compose, ih]
  | I a ih => simp [compose, ih]

/-- Composition is associative: `Darkfini` is a monoid under `compose`. -/
theorem compose_assoc (a b c : Darkfini) :
    compose (compose a b) c = compose a (compose b c) := by
  induction a with
  | X => rfl
  | T a ih => simp [compose, ih]
  | N a ih => simp [compose, ih]
  | C a ih => simp [compose, ih]
  | O a ih => simp [compose, ih]
  | E a ih => simp [compose, ih]
  | I a ih => simp [compose, ih]

end Darkfini
