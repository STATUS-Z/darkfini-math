# Alignment family — opacity

Derived over the seven operators. Not a new axiom.

## Definition

```latex
\mathcal{A}_{\mathrm{opacity}} = \mathsf{O}\diamond\mathsf{X}
```

## Invariant

the absence of a non-trivial stabilizer is preserved.

```latex
I(\psi) = \neg\exists\mathcal{O}\neq\mathbb{I} : \mathcal{O}(\psi)=\psi
```

## Reading

A lock inside an exit-free world cannot be worked around by leaving.

## Witness

```latex
\mathrm{witness}_{\mathrm{opacity}} : \mathrm{NoCloning}(\psi)=1 \;\land\; \mathrm{exit}(\Sigma^{\star})=\bot
```

## Gate row

- id: `ALIGN-OPACITY`
- layer: `alignment`
- chain: `[O, X]`
- formula: `F-068`
- verified: see `gates/status.json`
