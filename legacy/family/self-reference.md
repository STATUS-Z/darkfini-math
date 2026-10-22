# Family — Self-reference

The embedding family: worlds containing an element that drives the world by
being observed.

## Objects

Pairs `(Σ, γ)` with `γ ∈ Σ` and a behavior channel `behavior(γ, Σ)` whose output
is a desired trajectory.

## Theorems

- `EndogenousChange` — embedded elements change worlds without breaking them.
- `ObservationChannel` — the only channel from `γ` to `Σ` is behavior.
- `NonIntervention` — an embedded element is not an external operator.

## Compositions

- `E` alone: a seed placed in a world.
- `E ∘ T`: an embedded seed whose influence crosses a threshold.
- `E ∘ N`: an embedded element in a nested world, driving from inside.

## Gate row

- id: `FAM-E`
- family: `E`
- verified: see `gates/status.json`
