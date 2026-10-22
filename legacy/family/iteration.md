# Family — Iteration

The accumulation family: worlds presented as a composition of ordered increments.

## Objects

Triples `(Σ_0, {Δ_t}, T)` with `Σ_T = Δ_T ∘ … ∘ Δ_1 (Σ_0)`. The family contains
every world reachable by a finite ordered chain of increments from a base world.

## Theorems

- `AccumulationGrowth` — deviation from `Σ_0` is monotone in chain length for
  same-sign increments.
- `NonCommutativity` — increment order matters.
- `Invertibility` — `Σ_0` is recoverable only by inverting the full chain.

## Compositions

- `I` alone: a single accumulated history.
- `I ∘ T`: accumulation that drives a parameter across a threshold.
- `I ∘ X`: accumulation into an exit-free limit.

## Gate row

- id: `FAM-I`
- family: `I`
- verified: see `gates/status.json`
