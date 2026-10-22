# Axiom 6 — Accumulation

## Operator
`Σ_T = Δ_T ∘ … ∘ Δ_1 (Σ_0)` — a world is the composition of every increment applied to it.

## Symbol
```latex
\Sigma_T = \Delta_T \circ \dots \circ \Delta_1 (\Sigma_0)
```

## Invariants
- Increments are applied in order; the composition is not commutative.
- No increment can be skipped without changing the final state.
- The initial state `Σ_0` is recoverable only by inverting the full chain.

## Theorem
- `AccumulationGrowth`: the deviation of `Σ_T` from `Σ_0` is monotone in `T` for increments that share a sign, and the chain length is the only clock.

## Film instance
Sixty years of a life lived inside the dream, experienced as sixty years. The accumulated increments are real to the one who lived them, even though the world that hosted them was not.

## Gate row
- id: `AX-6`
- family: `I`
- verified: see `gates/status.json`
