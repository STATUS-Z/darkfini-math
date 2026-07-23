# Alignment family — aggregation

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{aggregation}} = \mathsf{C}\diamond\mathsf{O}
```

## Invariant

total content of the aggregate is conserved.

```latex
I(\{\mathcal{C}_{i_k}\}) = \sum_k \mathcal{C}_{i_k}
```

## Reading

Aggregating then locking preserves the sum.

## Witness

```latex
\mathrm{witness}_{\mathrm{aggregation}} : \Gamma(\mathcal{C}) = \sum_k\mathcal{C}_{i_k} \;\land\; \mathrm{NoCloning}(\Gamma(\mathcal{C}))=1
```

## Gate row

- id: `ALIGN-AGGREGATION`
- layer: `alignment`
- chain: `[C, O]`
- formula: `F-067`
- verified: see `gates/status.json`
