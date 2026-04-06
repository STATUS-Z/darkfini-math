# Modal semantics

`Sem_modal` reads a chain as a formula in a modal logic whose accessibility
relation is the operator action.

## The translation

```latex
\mathsf{Sem}_{\mathrm{modal}} : \mathsf{Formula}\to\mathsf{Formula}
```

## Reading

`T` is a threshold modality: `◇_T φ` holds when `φ` holds on the far side of
`d^{*}`. `N` is a nesting modality: `◇_N φ` holds when `φ` holds in a world
indistinguishable from this one. `X` is the terminal modality: `□_X φ` holds
when `φ` holds in every exit-free limit reachable from here.

## The four readings are parallel

A modal validity is not a categorical identity and is not a type inhabitation.
The repository records all three and refuses to collapse them.

## Gate row

- id: `SEM-MODAL`
- layer: `semantics`
- formulas: `F-016`
- verified: see `gates/status.json`
