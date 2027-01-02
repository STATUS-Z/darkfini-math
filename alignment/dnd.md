# The D&D alignment partition

Nine cells over two predicates. Derived, not axiomatic: every cell is a set of
chains drawn from the seven operators.

## The partition

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{LG}}&=\{\Gamma:\mathsf{Law}\land\mathsf{Good}\},\\
\mathcal{A}_{\mathrm{NG}}&=\{\Gamma:\mathsf{Neutral}_{Law}\land\mathsf{Good}\},\\
\mathcal{A}_{\mathrm{CG}}&=\{\Gamma:\mathsf{Chaos}\land\mathsf{Good}\},\\
\mathcal{A}_{\mathrm{LN}}&=\{\Gamma:\mathsf{Law}\land\mathsf{Neutral}_{V}\},\\
\mathcal{A}_{\mathrm{TN}}&=\{\Gamma:\mathsf{Neutral}_{Law}\land\mathsf{Neutral}_{V}\},\\
\mathcal{A}_{\mathrm{CN}}&=\{\Gamma:\mathsf{Chaos}\land\mathsf{Neutral}_{V}\},\\
\mathcal{A}_{\mathrm{LE}}&=\{\Gamma:\mathsf{Law}\land\mathsf{Evil}\},\\
\mathcal{A}_{\mathrm{NE}}&=\{\Gamma:\mathsf{Neutral}_{Law}\land\mathsf{Evil}\},\\
\mathcal{A}_{\mathrm{CE}}&=\{\Gamma:\mathsf{Chaos}\land\mathsf{Evil}\},\\
\mathcal{A}_{\mathrm{DND}}&=
\bigsqcup_{x}\mathcal{A}_{x}.
\end{aligned}
```

## The predicates

```latex
\mathrm{Align}_I(\Gamma)\in\{-1,0,+1\},\quad \Delta V(\Gamma)\in\{-1,0,+1\}
```

- `Align_I = +1` — the composite preserves invariant `I` (Law).
- `Align_I = 0` — the invariant is neither preserved nor broken (Neutral).
- `Align_I = -1` — the invariant is broken (Chaos).
- `ΔV > 0` — the composite increases the value it acts on (Good).
- `ΔV < 0` — the composite decreases it (Evil).

## The cells

| Cell | Chain | Law | Good |
|---|---|---|---|
| `LG` | `[T, I]` | +1 | +1 |
| `NG` | `[T]` | 0 | +1 |
| `CG` | `[E, T]` | -1 | +1 |
| `LN` | `[T, O, N, N, N, I, O, O, T, T, E, O, I, I, N, X]` | +1 | 0 |
| `TN` | `[]` | 0 | 0 |
| `CN` | `[N]` | -1 | 0 |
| `LE` | `[C, O]` | +1 | -1 |
| `NE` | `[C]` | 0 | -1 |
| `CE` | `[O]` | -1 | -1 |

## Note on `TN`

`TN` is the empty chain. It is the identity: no operator applied, so neither the
invariant nor the value moves. It is a legitimate cell, not a missing row.

## Gate rows

- ids: `ALIGN-LG`, `ALIGN-NG`, `ALIGN-CG`, `ALIGN-LN`, `ALIGN-TN`,
  `ALIGN-CN`, `ALIGN-LE`, `ALIGN-NE`, `ALIGN-CE`
- source: `alignment/dnd.yaml`
- verified: see `gates/status.json`
