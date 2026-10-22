# Axiom 7 — No-return

## Operator
`exit(Σ^{*}) = ⊥ ∧ Σ^{*} = lim Σ_t` — a terminal world has no exit map, and it is the limit of its own history.

## Symbol
```latex
\mathrm{exit}(\Sigma^{*}) = \bot \;\land\; \Sigma^{*} = \lim_{t \to \infty} \Sigma_t
```

## Invariants
- `exit` is undefined on `Σ^{*}`: no map returns an inhabitant to a prior world.
- `Σ^{*}` is a limit point of the trajectory, not an arbitrary state.
- The terminal property is absorbing: every `Σ_t` in the tail maps into `Σ^{*}`.

## Theorem
- `ClosedWorldTerminal`: a world that is both a limit and exit-free is absorbing; once entered, every forward orbit remains inside it.

## Film instance
The top is spinning and the question is whether it falls. The refusal to look is the axiom: there is no exit from the world that has already closed, so the question of the fall has no operator.

## Gate row
- id: `AX-7`
- family: `X`
- verified: see `gates/status.json`
