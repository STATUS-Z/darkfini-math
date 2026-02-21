# Operators — the shallow layer

The seven generators of `Syn`. Each is a unary endomorphism on worlds.

```latex
\mathsf{Syn} = \left\langle \mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X} \right\rangle
```

## Signatures

| Type | Signature | Axiom | Formula |
|---|---|---|---|
| `T` | `T : threshold` | AX-1 | `F-002` |
| `N` | `N : nesting` | AX-2 | `F-003` |
| `C` | `C : aggregation` | AX-3 | `F-004` |
| `O` | `O : opacity` | AX-4 | `F-005` |
| `E` | `E : embedding` | AX-5 | `F-006` |
| `I` | `I : accumulation` | AX-6 | `F-007` |
| `X` | `X : termination` | AX-7 | `F-008` |

## The seven axioms

```latex
\mathsf{T}:\quad \exists d^{\star}>0 : \mathrm{constraint}(S,d^{\star})=0
```

```latex
\mathsf{N}:\quad \exists f:\Sigma\to\Sigma : f(\sigma)\subset\sigma \;\land\; \mathrm{indist}(f(\sigma),\sigma)=1
```

```latex
\mathsf{C}:\quad \Gamma(\mathcal{C}_{i_1},\dots,\mathcal{C}_{i_n}) = \sum_k\mathcal{C}_{i_k}
```

```latex
\mathsf{O}:\quad \mathrm{NoCloning}(\psi)=1 \;\Longrightarrow\; \forall\mathcal{O}: \mathcal{O}(\psi)=\psi \;\Longrightarrow\; \mathcal{O}=\mathbb{I}
```

```latex
\mathsf{E}:\quad \gamma\in\Sigma \;\land\; \mathrm{behavior}(\gamma,\Sigma)\to\mathrm{desired}
```

```latex
\mathsf{I}:\quad \Sigma_T = \Delta_T\circ\dots\circ\Delta_1(\Sigma_0)
```

```latex
\mathsf{X}:\quad \mathrm{exit}(\Sigma^{\star})=\bot \;\land\; \Sigma^{\star} = \lim_{t\to\infty}\Sigma_t
```

## Purity

```latex
\mathrm{GeYang}(S,G)=1 \;\Longleftrightarrow\; \mathrm{internal}(S) \;\land\; \mathrm{own\_mechanisms}(S) \;\land\; \mathrm{override\_intent}(G,S)
```

## Gate row

- id: `SYN-OPERATORS`
- layer: `syntax`
- formulas: `F-001` … `F-008`, `F-010`
- verified: see `gates/status.json`
