# Foundations

The four semantics are parallel foundations, not a hierarchy.

## The claim

A theorem may be provable in one foundation and not another. The repository
therefore records *which* foundation a theorem is proved in, and refuses to
infer a theorem in one foundation from a proof in another.

## The four

| Foundation | File | Object language |
|---|---|---|
| Type-theoretic | `semantics/type-theoretic.md` | chains as types |
| Categorical | `semantics/categorical.md` | chains as a free monad |
| Operadic | `semantics/operadic.md` | chains as trees |
| Modal | `semantics/modal.md` | chains as modalities |

## Consequence for the gate

A theorem row must name its foundation. The Lean layer is the type-theoretic
foundation made executable. A theorem proved there is a theorem *of that
foundation*; it is not automatically a theorem of the categorical reading.

## Gate row

- id: `MET-FOUNDATIONS`
- layer: `metamathematics`
- verified: see `gates/status.json`
