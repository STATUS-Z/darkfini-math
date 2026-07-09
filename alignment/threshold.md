# Alignment family — threshold

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{threshold}} = \mathsf{T}\diamond\mathsf{I}
```

## Invariant

the constraint sign change is preserved.

```latex
I(\Sigma) = \mathrm{sign}\bigl(\mathrm{constraint}(\Sigma, d^{\star})\bigr)
```

## Reading

The dose crossing survives an accumulated history.

## Witness

```latex
\mathrm{witness}_{\mathrm{threshold}} : \mathrm{constraint}(\Sigma_0, d^{\star}) = 0 \;\land\; \mathrm{constraint}(\Sigma_T, d^{\star}) = 0
```

## Gate row

- id: `ALIGN-THRESHOLD`
- layer: `alignment`
- chain: `[T, I]`
- formula: `F-065`
- verified: see `gates/status.json`
