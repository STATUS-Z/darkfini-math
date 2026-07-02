# The alignment system

The alignment system is the category of composable Darkfini pairs whose
composite preserves a named invariant. It is **derived** over the seven
operators, not a new axiom.

## The category

```latex
\mathcal{A}_{\mathrm{align}} = \mathrm{Arr}(\mathcal{D})
```

## The predicate

```latex
\mathrm{Align}_{I}(\Gamma) \;\Longleftrightarrow\; \forall s\in\mathrm{dom}(\Gamma):\; I(\Gamma(s))=I(s)
```

## The object

```latex
\mathcal{A}_{I} = \left\{ \Gamma\in\mathrm{Arr}(\mathcal{D}) : \mathrm{Align}_{I}(\Gamma) \right\}
```

## The union

```latex
\mathcal{A}_{\mathrm{align}} = \bigcup_{I\in\mathcal{I}} \mathcal{A}_{I}
```

## The tensor

```latex
\mathcal{T}_{\mathrm{align}} : \mathcal{A}_{I_1} \times \mathcal{A}_{I_2} \to \mathcal{A}_{I_1\circ I_2}
```

## The named families

| Family | Chain | Invariant | File |
|---|---|---|---|
| threshold | `T ⋄ I` | constraint sign change preserved | `alignment/threshold.md` |
| nesting | `N ⋄ E` | indistinguishability preserved | `alignment/nesting.md` |
| aggregation | `C ⋄ O` | total content conserved | `alignment/aggregation.md` |
| opacity | `O ⋄ X` | no non-trivial stabilizer | `alignment/opacity.md` |
| embedding | `E ⋄ T` | host invariants intact | `alignment/embedding.md` |
| accumulation | `I ⋄ C` | order-invariant sum | `alignment/accumulation.md` |
| terminal | `X ⋄ N` | exit-freedom survives nesting | `alignment/terminal.md` |
| self | `E ⋄ E` | embedded element drives embedded element | `alignment/system.md` |

## Gate row

- id: `ALIGN-SYSTEM`
- layer: `alignment`
- formulas: `F-062`, `F-063`, `F-064`, `F-072`, `F-073`, `F-074`
- verified: see `gates/status.json`
