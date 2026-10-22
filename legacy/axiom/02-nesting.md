# Axiom 2 — Nesting

## Operator
`f(σ) ⊂ σ` — a nested world is a proper substructure of the world that hosts it.

## Symbol
```latex
\exists f : \Sigma \to \Sigma : f(\sigma) \subset \sigma \land \mathrm{indist}(f(\sigma), \sigma) = 1
```

## Invariants
- Inclusion is proper: the inner world is strictly smaller than the outer.
- Indistinguishability is total from the inside: no inhabitant of `f(σ)` can detect `σ \ f(σ)`.
- Nesting composes: `f(f(σ)) ⊂ f(σ) ⊂ σ` without loss of the indistinguishability invariant.

## Theorem
- `HiddenDepth`: for any nested chain of length `n`, the depth is not observable from within any level; the observer at level `k` measures a flat world.

## Film instance
A dream inside a dream. The dreamer in the second level has no access to the first. Each level is fully furnished and fully convincing — the containment is invisible from inside.

## Gate row
- id: `AX-2`
- family: `N`
- verified: see `gates/status.json`
