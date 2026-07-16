# Alignment family — nesting

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{nesting}} = \mathsf{N}\diamond\mathsf{E}
```

## Invariant

indistinguishability of the inner level is preserved.

```latex
I(\sigma) = \mathrm{indist}(f(\sigma), \sigma)
```

## Reading

An embedded element cannot detect the seam of its own level.

## Witness

```latex
\mathrm{witness}_{\mathrm{nesting}} : \gamma\in f(\sigma) \;\land\; \mathrm{indist}(f(\sigma),\sigma)=1
```

## Gate row

- id: `ALIGN-NESTING`
- layer: `alignment`
- chain: `[N, E]`
- formula: `F-066`
- verified: see `gates/status.json`
