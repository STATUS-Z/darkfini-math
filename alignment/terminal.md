# Alignment family — terminal

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{terminal}} = \mathsf{X}\diamond\mathsf{N}
```

## Invariant

exit-freedom survives nesting.

```latex
I(\Sigma^{\star}) = \mathrm{exit}(\Sigma^{\star})=\bot
```

## Reading

A terminal world nested inside another world is still terminal from within.

## Witness

```latex
\mathrm{witness}_{\mathrm{terminal}} : \mathrm{exit}(\Sigma^{\star})=\bot \;\land\; f(\sigma)\subset\sigma
```

## Gate row

- id: `ALIGN-TERMINAL`
- layer: `alignment`
- chain: `[X, N]`
- formula: `F-071`
- verified: see `gates/status.json`
