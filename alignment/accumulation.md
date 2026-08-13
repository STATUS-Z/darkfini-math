# Alignment family — accumulation

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{accumulation}} = \mathsf{I}\diamond\mathsf{C}
```

## Invariant

the accumulated sum is order-invariant.

```latex
I(\{\mathcal{C}_{i_k}\}) = \sum_k \mathcal{C}_{i_k}
```

## Reading

An accumulated history aggregates the same way regardless of constituent order.

## Witness

```latex
\mathrm{witness}_{\mathrm{accumulation}} : \Sigma_T = \Delta_T\circ\dots\circ\Delta_1(\Sigma_0) \;\land\; \Gamma(\mathcal{C}) = \sum_k\mathcal{C}_{i_k}
```

## Gate row

- id: `ALIGN-ACCUMULATION`
- layer: `alignment`
- chain: `[I, C]`
- formula: `F-070`
- verified: see `gates/status.json`
