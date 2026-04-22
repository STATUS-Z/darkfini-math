# Theorem registry

Every theorem in `Met` is a row. A theorem without a proof and a gate row is a
conjecture, not a theorem.

## Core theorems

```latex
\mathrm{rumor}(c)=1 \;\Longrightarrow\; \mathrm{adm}(c)=0
```

```latex
E(c)<4 \;\Longrightarrow\; \mathrm{adm}(c)=0
```

```latex
R(\pi_c)=0 \;\Longrightarrow\; \mathrm{adm}(c)=0
```

```latex
\beta(c)=\bot \;\Longrightarrow\; \mathrm{adm}(c)=0
```

```latex
\mathrm{Obs}(S)\cap\mathrm{Payload}(\partial S) = \emptyset
```

```latex
\mathrm{work\_out} \le \mathrm{capacity\_in}
```

```latex
\mathrm{source}(S) = 0
```

## Machine-checked theorems

These are proved in `metamathematics/lean/` and checked by the Lean gate.

| Theorem | File | Status |
|---|---|---|
| `closure` | `Closure.lean` | see `gates/status.json` |
| `compose_assoc` | `Darkfini.lean` | see `gates/status.json` |
| `compose_eps` | `Darkfini.lean` | see `gates/status.json` |
| `eps_compose` | `Darkfini.lean` | see `gates/status.json` |
| `monoid_laws` | `Closure.lean` | see `gates/status.json` |
| `closed_under_compose` | `Closure.lean` | see `gates/status.json` |

## Gate row

- id: `MET-THEOREMS`
- layer: `metamathematics`
- formulas: `F-021` … `F-027`
- verified: see `gates/status.json`
