# System readings

How a Darkfini chain is read against a running system.

## The translation rule

```latex
\mathrm{Reading}(S,\Gamma) = \text{the state }s\in S \text{ such that }\Gamma(s) \text{ is observed}
```

## Persistence

```latex
\forall n\in\mathcal{N}_t :\quad n\in\mathcal{N}_{t-1} \;\lor\; \mathrm{spawn}(n)
```

```latex
\mathrm{id}(\alpha_t)=\mathrm{id}(\alpha_{t-1}) \;\Longrightarrow\; \mu(\alpha_t)\supseteq\mu(\alpha_{t-1})
```

```latex
\alpha\notin\mathcal{A}_{t+1} \;\Longrightarrow\; \mathrm{retire}(\alpha)\in\Delta_t
```

## Graph generation

```latex
E_t = E_t^{\mathrm{obs}} \;\cup\; E_t^{\mathrm{gen}}
```

```latex
E_t^{\mathrm{gen}} = \{(u,v):\alpha_u\text{ chose }\alpha_v\}
```

```latex
\mathrm{CG}(\alpha) = \bigl(\text{adaptive }\pi\bigr) \;\land\; \bigl(\text{hard envelope }\mathcal{E}\bigr)
```

```latex
\forall\alpha :\quad \pi(\alpha)\in\mathcal{E}
```

## Two-layer composition

```latex
\mathcal{L} = \bigl(\mathcal{L}_{\mathrm{coh}},\; \mathcal{L}_{\mathrm{class}}\bigr)
```

```latex
\forall r\in\mathcal{L}_{\mathrm{coh}} :\quad \mathrm{deadline}(r)=\tau_r \;\land\; \mathrm{loss}(r)\text{ irreversible}
```

```latex
\mathcal{L}_{\mathrm{class}}\text{ recomputes every state from neighbors}
```

```latex
\mathcal{L}_{\mathrm{coh}}\text{ cannot function without } \mathcal{L}_{\mathrm{class}}
```

```latex
\mathcal{L}_{\mathrm{class}}\text{ is unaware of } \mathcal{L}_{\mathrm{coh}}
```

```latex
\mathrm{Obs}(\mathcal{L}_{\mathrm{class}}) \cap \mathrm{Payload}(\mathcal{L}_{\mathrm{coh}}) = \emptyset
```

## Gate row

- id: `APP-SYSTEM`
- layer: `applications`
- formulas: `F-037` … `F-043`, `F-056` … `F-061`
- verified: see `gates/status.json`
