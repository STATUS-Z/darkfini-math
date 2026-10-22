# Axiom 1 — Threshold

## Operator
`A(d) = c·d` — effect scales linearly in dose until the constraint crosses zero.

## Symbol
```latex
\exists d^{*} > 0 : \mathrm{constraint}(d^{*}) = 0
```

## Invariants
- The constraint is real and satisfied for all `d < d^{*}`.
- The constraint is inverted — violated in the direction of the desired behavior — for all `d > d^{*}`.
- No parameter other than `d` changes across the crossing.

## Theorem
- `ThresholdInversion`: there exists a unique `d^{*}` such that `constraint` changes sign exactly once, and `A` is monotone on both sides of it.

## Film instance
The crew must go exactly `d^{*} = 5 d_{base}` deep. Four levels is a dream. Six levels is dissolution. Five is the only depth at which the sedative still holds.

## Gate row
- id: `AX-1`
- family: `T`
- verified: see `gates/status.json`
