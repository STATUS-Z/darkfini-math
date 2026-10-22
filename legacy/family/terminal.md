# Family — Terminal

The no-return family: exit-free limit worlds.

## Objects

Worlds `Σ^{*}` with `exit(Σ^{*}) = ⊥` and `Σ^{*} = lim Σ_t` for some trajectory.
The family contains every absorbing limit of a Darkfini chain.

## Theorems

- `ClosedWorldTerminal` — an exit-free limit is absorbing.
- `TailAbsorption` — every sufficiently late `Σ_t` maps into `Σ^{*}`.
- `NoReturnMap` — no operator returns an inhabitant to a prior world.

## Compositions

- `X` alone: a terminal world.
- `X ∘ I`: a terminal reached by accumulation.
- `X ∘ N`: a terminal hidden inside a nested level.

## Gate row

- id: `FAM-X`
- family: `X`
- verified: see `gates/status.json`
