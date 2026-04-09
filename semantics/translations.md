# Translations between the four semantics

The four readings are connected by type-preserving translations. Each is a
formula, not a prose claim.

```latex
\begin{aligned}
\tau_{\mathrm{type}\to\mathrm{cat}} &: \mathsf{Sem}_{\mathrm{type}} \to \mathsf{Sem}_{\mathrm{cat}}, \\
\tau_{\mathrm{cat}\to\mathrm{op}} &: \mathsf{Sem}_{\mathrm{cat}} \to \mathsf{Sem}_{\mathrm{op}}, \\
\tau_{\mathrm{op}\to\mathrm{modal}} &: \mathsf{Sem}_{\mathrm{op}} \to \mathsf{Sem}_{\mathrm{modal}}.
\end{aligned}
```

## The general shape

```latex
\tau_{ij} : \mathsf{Sem}_i \to \mathsf{Sem}_j \quad\text{type-preserving translation}
```

## Table

| From | To | Preserves | Formula |
|---|---|---|---|
| `Sem_type` | `Sem_cat` | chain length | `F-020` |
| `Sem_cat` | `Sem_op` | linear structure | `F-020` |
| `Sem_op` | `Sem_modal` | branching depth | `F-020` |

## Directionality

The translations are not assumed invertible. A chain has one type, one
categorical reading, one operadic reading, and one modal reading; the map from
chain to reading is total in each case, but the map back is not claimed.

## Gate row

- id: `SEM-TRANSLATIONS`
- layer: `semantics`
- formulas: `F-017`, `F-020`
- verified: see `gates/status.json`
