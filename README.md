# darkfini-math

> A claim that never met a test is rumor. If it cannot be re-run, it does not count.

## 5-second read

$$
\mathfrak{D}=\bigl(\mathsf{Syn},\mathsf{Sem},\mathsf{Met},\mathsf{App},\mathsf{Align},\mathsf{Gate}\bigr)
$$

![Syn](https://img.shields.io/badge/Syn-Syn-007ec6?style=for-the-badge) ![Sem](https://img.shields.io/badge/Sem-Sem-8b5cf6?style=for-the-badge) ![Met](https://img.shields.io/badge/Met-Met-d4a017?style=for-the-badge) ![App](https://img.shields.io/badge/App-App-2da44e?style=for-the-badge) ![Align](https://img.shields.io/badge/Align-Align-fe7d37?style=for-the-badge) ![Gate](https://img.shields.io/badge/Gate-Gate-cf222e?style=for-the-badge)

**36/120** formulas carry a Lean proof (evidence 4). The remaining **84** are structural claims: present, extracted, and named `proof missing`.

## Named rows

Rows that are not formulas: alignments, executable checks, layer markers, and the derived-combinator layer.

### REPLICATOR — 18 rows, 18 at evidence 4

- `✓` **REPLICATOR-AM** · E=4 · derived combinator AM (cites F-104)

- `✓` **REPLICATOR-CC** · E=4 · derived combinator CC (cites F-105)

- `✓` **REPLICATOR-COHERENT** · E=4 · derived combinator COHERENT (cites F-110)

- `✓` **REPLICATOR-DECOHERE** · E=4 · derived combinator DECOHERE (cites F-114)

- `✓` **REPLICATOR-ER** · E=4 · derived combinator ER (cites F-104)

- `✓` **REPLICATOR-II** · E=4 · derived combinator II (cites F-105)

- `✓` **REPLICATOR-OE** · E=4 · derived combinator OE (cites F-106)

- `✓` **REPLICATOR-ORDEREDAPPEND** · E=4 · derived combinator ORDEREDAPPEND (cites F-113)

- `✓` **REPLICATOR-PB** · E=4 · derived combinator PB (cites F-105)

- `✓` **REPLICATOR-PHASE** · E=4 · derived combinator PHASE (cites F-110)

- `✓` **REPLICATOR-PRESERVES** · E=4 · derived combinator PRESERVES (cites F-113)

- `✓` **REPLICATOR-R** · E=4 · derived combinator R (cites F-108)

- `✓` **REPLICATOR-RG** · E=4 · derived combinator RG (cites F-104)

- `✓` **REPLICATOR-RH** · E=4 · derived combinator RH (cites F-104)

- `✓` **REPLICATOR-SCRAMBLED** · E=4 · derived combinator SCRAMBLED (cites F-114)

- `✓` **REPLICATOR-SL** · E=4 · derived combinator SL (cites F-105)

- `✓` **REPLICATOR-SPATIAL** · E=4 · derived combinator SPATIAL (cites F-110)

- `✓` **REPLICATOR-TM** · E=4 · derived combinator TM (cites F-106)


### ALIGN — 17 rows, 0 at evidence 4

- `·` **ALIGN-ACCUMULATION** · E=3 · proof missing

- `·` **ALIGN-AGGREGATION** · E=3 · proof missing

- `·` **ALIGN-CE** · E=3 · proof missing

- `·` **ALIGN-CG** · E=3 · proof missing

- `·` **ALIGN-CN** · E=3 · proof missing

- `·` **ALIGN-EMBEDDING** · E=3 · proof missing

- `·` **ALIGN-LE** · E=3 · proof missing

- `·` **ALIGN-LG** · E=3 · proof missing

- `·` **ALIGN-LN** · E=3 · proof missing

- `·` **ALIGN-NE** · E=3 · proof missing

- `·` **ALIGN-NESTING** · E=3 · proof missing

- `·` **ALIGN-NG** · E=3 · proof missing

- `·` **ALIGN-OPACITY** · E=3 · proof missing

- `·` **ALIGN-SELF** · E=3 · proof missing

- `·` **ALIGN-TERMINAL** · E=3 · proof missing

- `·` **ALIGN-THRESHOLD** · E=3 · proof missing

- `·` **ALIGN-TN** · E=3 · proof missing


### EXEC — 2 rows, 0 at evidence 4

- `·` **EXEC-ENUMERATE** · E=3 · proof missing

- `·` **EXEC-FILTER** · E=3 · proof missing


### LAYER — 6 rows, 0 at evidence 4

- `·` **LAYER-ALIGNMENT** · E=3 · proof missing

- `·` **LAYER-APPLICATIONS** · E=3 · proof missing

- `·` **LAYER-GATE** · E=3 · proof missing

- `·` **LAYER-METAMATHEMATICS** · E=3 · proof missing

- `·` **LAYER-SEMANTICS** · E=3 · proof missing

- `·` **LAYER-SYNTAX** · E=3 · proof missing


## 60-second read

<details><summary>Layers, semantics, gate rule</summary>

Six layers. Four parallel semantics. Every claim is a gate row with either a measured value or a named refusal.

$$E(c)=4\iff R(\pi_c)=1\land\exists r\in H:r.n=c\land r.v\neq\bot\land r.\mathrm{proof}\neq\bot$$

The syntactic layer is the free monoid of chains over seven operators:

$$\mathsf{Syn}=\text{free monoid of chains over seven operators.}$$

</details>

## Full registry

### F-001 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{GeYang}(S,G)=1 \;\Longleftrightarrow\; \mathrm{internal}(S) \;\land\; \mathrm{own\_mechanisms}(S) \;\land\; \mathrm{override\_intent}(G,S)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{GeYang}(S,G)=1 \;\Longleftrightarrow\; \mathrm{internal}(S) \;\land\; \mathrm{own\_mechanisms}(S) \;\land\; \mathrm{override\_intent}(G,S)
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-002 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{T}:\quad \exists d^{\star}>0 : \mathrm{constraint}(S,d^{\star})=0
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{T}:\quad \exists d^{\star}>0 : \mathrm{constraint}(S,d^{\star})=0
\end{aligned}
```

*reason:* `proof missing`

### F-003 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{N}:\quad \exists f:\Sigma\to\Sigma : f(\sigma)\subset\sigma \;\land\; \mathrm{indist}(f(\sigma),\sigma)=1
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{N}:\quad \exists f:\Sigma\to\Sigma : f(\sigma)\subset\sigma \;\land\; \mathrm{indist}(f(\sigma),\sigma)=1
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-004 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{C}:\quad \Gamma(\mathcal{C}_{i_1},\dots,\mathcal{C}_{i_n}) = \sum_k\mathcal{C}_{i_k}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{C}:\quad \Gamma(\mathcal{C}_{i_1},\dots,\mathcal{C}_{i_n}) = \sum_k\mathcal{C}_{i_k}
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-005 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{O}:\quad \mathrm{NoCloning}(\psi)=1 \;\Longrightarrow\; \forall\mathcal{O}: \mathcal{O}(\psi)=\psi \;\Longrightarrow\; \mathcal{O}=\mathbb{I}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{O}:\quad \mathrm{NoCloning}(\psi)=1 \;\Longrightarrow\; \forall\mathcal{O}: \mathcal{O}(\psi)=\psi \;\Longrightarrow\; \mathcal{O}=\mathbb{I}
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-006 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{E}:\quad \gamma\in\Sigma \;\land\; \mathrm{behavior}(\gamma,\Sigma)\to\mathrm{desired}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{E}:\quad \gamma\in\Sigma \;\land\; \mathrm{behavior}(\gamma,\Sigma)\to\mathrm{desired}
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-007 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{I}:\quad \Sigma_T = \Delta_T\circ\dots\circ\Delta_1(\Sigma_0)
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{I}:\quad \Sigma_T = \Delta_T\circ\dots\circ\Delta_1(\Sigma_0)
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-008 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{X}:\quad \mathrm{exit}(\Sigma^{\star})=\bot \;\land\; \Sigma^{\star} = \lim_{t\to\infty}\Sigma_t
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{X}:\quad \mathrm{exit}(\Sigma^{\star})=\bot \;\land\; \Sigma^{\star} = \lim_{t\to\infty}\Sigma_t
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-009 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Chain} ::= \epsilon \mid \mathsf{T}\,\mathsf{Chain} \mid \mathsf{N}\,\mathsf{Chain} \mid \mathsf{C}\,\mathsf{Chain} \mid \mathsf{O}\,\mathsf{Chain} \mid \mathsf{E}\,\mathsf{Chain} \mid \mathsf{I}\,\mathsf{Chain} \mid \mathsf{X}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Chain} ::= \epsilon \mid \mathsf{T}\,\mathsf{Chain} \mid \mathsf{N}\,\mathsf{Chain} \mid \mathsf{C}\,\mathsf{Chain} \mid \mathsf{O}\,\mathsf{Chain} \mid \mathsf{E}\,\mathsf{Chain} \mid \mathsf{I}\,\mathsf{Chain} \mid \mathsf{X}
\end{aligned}
```

*reason:* `proof missing`

### F-010 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Darkfini} = \left\langle \mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X} \right\rangle
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Darkfini} = \left\langle \mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X} \right\rangle
\end{aligned}
```

*proof:* `Darkfini.closure`

### F-011 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
x,y\in\mathsf{Darkfini} \;\Longrightarrow\; x\circ y\in\mathsf{Darkfini}
\end{aligned}
$$

```latex
\begin{aligned}
x,y\in\mathsf{Darkfini} \;\Longrightarrow\; x\circ y\in\mathsf{Darkfini}
\end{aligned}
```

*proof:* `Darkfini.closure`

### F-012 · Syn ![layer](https://img.shields.io/badge/layer-Syn-007ec6?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\forall x\in\mathsf{Darkfini} :\quad x = \Gamma_k\circ\dots\circ\Gamma_1 \;\land\; \Gamma_i \in \{\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}\}
\end{aligned}
$$

```latex
\begin{aligned}
\forall x\in\mathsf{Darkfini} :\quad x = \Gamma_k\circ\dots\circ\Gamma_1 \;\land\; \Gamma_i \in \{\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}\}
\end{aligned}
```

*proof:* `Darkfini.compose_assoc`

### F-013 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Sem}_{\mathrm{type}} : \mathsf{Chain}\to\mathsf{Type}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Sem}_{\mathrm{type}} : \mathsf{Chain}\to\mathsf{Type}
\end{aligned}
```

*reason:* `proof missing`

### F-014 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Sem}_{\mathrm{cat}} : \mathcal{C}\to\mathcal{C}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Sem}_{\mathrm{cat}} : \mathcal{C}\to\mathcal{C}
\end{aligned}
```

*reason:* `proof missing`

### F-015 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Sem}_{\mathrm{op}} : \mathsf{Tree}\to\mathsf{Tree}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Sem}_{\mathrm{op}} : \mathsf{Tree}\to\mathsf{Tree}
\end{aligned}
```

*reason:* `proof missing`

### F-016 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathsf{Sem}_{\mathrm{modal}} : \mathsf{Formula}\to\mathsf{Formula}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{Sem}_{\mathrm{modal}} : \mathsf{Formula}\to\mathsf{Formula}
\end{aligned}
```

*reason:* `proof missing`

### F-017 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\tau_{ij} : \mathsf{Sem}_i \to \mathsf{Sem}_j \quad\text{type-preserving translation}
\end{aligned}
$$

```latex
\begin{aligned}
\tau_{ij} : \mathsf{Sem}_i \to \mathsf{Sem}_j \quad\text{type-preserving translation}
\end{aligned}
```

*reason:* `proof missing`

### F-018 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
F = \mathsf{T} + \mathsf{N} + \mathsf{C} + \mathsf{O} + \mathsf{E} + \mathsf{I}, \qquad \mathsf{Darkfini}_{\mathrm{cat}} = \mu X.\, \bigl(1+F(X)\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
F = \mathsf{T} + \mathsf{N} + \mathsf{C} + \mathsf{O} + \mathsf{E} + \mathsf{I}, \qquad \mathsf{Darkfini}_{\mathrm{cat}} = \mu X.\, \bigl(1+F(X)\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-019 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{D} = \mathrm{FreeOperad}\bigl(\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}\bigr), \qquad \mathsf{Chain} = \mathrm{Tree}(\mathcal{D})
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{D} = \mathrm{FreeOperad}\bigl(\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}\bigr), \qquad \mathsf{Chain} = \mathrm{Tree}(\mathcal{D})
\end{aligned}
```

*reason:* `proof missing`

### F-020 · Sem ![layer](https://img.shields.io/badge/layer-Sem-8b5cf6?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\tau_{\mathrm{type}\to\mathrm{cat}} &: \mathsf{Sem}_{\mathrm{type}} \to \mathsf{Sem}_{\mathrm{cat}}, \\
\tau_{\mathrm{cat}\to\mathrm{op}} &: \mathsf{Sem}_{\mathrm{cat}} \to \mathsf{Sem}_{\mathrm{op}}, \\
\tau_{\mathrm{op}\to\mathrm{modal}} &: \mathsf{Sem}_{\mathrm{op}} \to \mathsf{Sem}_{\mathrm{modal}}.
\end{aligned}
$$

```latex
\begin{aligned}
\tau_{\mathrm{type}\to\mathrm{cat}} &: \mathsf{Sem}_{\mathrm{type}} \to \mathsf{Sem}_{\mathrm{cat}}, \\
\tau_{\mathrm{cat}\to\mathrm{op}} &: \mathsf{Sem}_{\mathrm{cat}} \to \mathsf{Sem}_{\mathrm{op}}, \\
\tau_{\mathrm{op}\to\mathrm{modal}} &: \mathsf{Sem}_{\mathrm{op}} \to \mathsf{Sem}_{\mathrm{modal}}.
\end{aligned}
```

*reason:* `proof missing`

### F-021 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{rumor}(c)=1 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{rumor}(c)=1 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
```

*reason:* `proof missing`

### F-022 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
E(c)<4 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
$$

```latex
\begin{aligned}
E(c)<4 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
```

*reason:* `proof missing`

### F-023 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
R(\pi_c)=0 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
$$

```latex
\begin{aligned}
R(\pi_c)=0 \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
```

*reason:* `proof missing`

### F-024 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\beta(c)=\bot \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
$$

```latex
\begin{aligned}
\beta(c)=\bot \;\Longrightarrow\; \mathrm{adm}(c)=0
\end{aligned}
```

*reason:* `proof missing`

### F-025 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Obs}(S)\cap\mathrm{Payload}(\partial S) = \emptyset
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Obs}(S)\cap\mathrm{Payload}(\partial S) = \emptyset
\end{aligned}
```

*reason:* `proof missing`

### F-026 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{work\_out} \le \mathrm{capacity\_in}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{work\_out} \le \mathrm{capacity\_in}
\end{aligned}
```

*reason:* `proof missing`

### F-027 · Met ![layer](https://img.shields.io/badge/layer-Met-d4a017?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{source}(S) = 0
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{source}(S) = 0
\end{aligned}
```

*reason:* `proof missing`

### F-028 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{B}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{B}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-029 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
G_t = \bigl(V_t,\;E_t,\;A_t,\;T_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
G_t = \bigl(V_t,\;E_t,\;A_t,\;T_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-030 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{B}^{\star}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t,\;\mathcal{N}_t,\;\mathcal{T}_t,\;\mathcal{R}_t,\;\mathcal{M}_t,\;\Pi_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{B}^{\star}_t = \bigl(G_t,\;C_t,\;P_t,\;F_t,\;\mathcal{N}_t,\;\mathcal{T}_t,\;\mathcal{R}_t,\;\mathcal{M}_t,\;\Pi_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-031 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{N}_t = \{n_i\}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{N}_t = \{n_i\}
\end{aligned}
```

*reason:* `proof missing`

### F-032 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
n_i = \bigl(\mathrm{id}_i,\;\mu_i,\;\pi_i,\;\omega_i,\;\tau_i\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
n_i = \bigl(\mathrm{id}_i,\;\mu_i,\;\pi_i,\;\omega_i,\;\tau_i\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-033 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{T}_t = \bigl(\mathcal{F}_t,\;\rho_t,\;\Lambda_t,\;\mathrm{reach}_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{T}_t = \bigl(\mathcal{F}_t,\;\rho_t,\;\Lambda_t,\;\mathrm{reach}_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-034 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{R}_t = \bigl(\mathrm{provider}_t,\;\rho_t^{\mathrm{res}},\;\kappa_t^{\mathrm{res}},\;\mathrm{scope}_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{R}_t = \bigl(\mathrm{provider}_t,\;\rho_t^{\mathrm{res}},\;\kappa_t^{\mathrm{res}},\;\mathrm{scope}_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-035 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{M}_t = \bigl(\mathrm{ipc}_t,\;\mathrm{mpki}_t,\;\mathrm{bw}_t,\;\mathrm{cycles}_t\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{M}_t = \bigl(\mathrm{ipc}_t,\;\mathrm{mpki}_t,\;\mathrm{bw}_t,\;\mathrm{cycles}_t\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-036 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\Pi_t = \bigl(\text{induction profile},\;\text{NAS step},\;\text{transport step},\;\text{draw decision}\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\Pi_t = \bigl(\text{induction profile},\;\text{NAS step},\;\text{transport step},\;\text{draw decision}\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-037 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\forall n\in\mathcal{N}_t :\quad n\in\mathcal{N}_{t-1} \;\lor\; \mathrm{spawn}(n)
\end{aligned}
$$

```latex
\begin{aligned}
\forall n\in\mathcal{N}_t :\quad n\in\mathcal{N}_{t-1} \;\lor\; \mathrm{spawn}(n)
\end{aligned}
```

*reason:* `proof missing`

### F-038 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{id}(\alpha_t)=\mathrm{id}(\alpha_{t-1}) \;\Longrightarrow\; \mu(\alpha_t)\supseteq\mu(\alpha_{t-1})
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{id}(\alpha_t)=\mathrm{id}(\alpha_{t-1}) \;\Longrightarrow\; \mu(\alpha_t)\supseteq\mu(\alpha_{t-1})
\end{aligned}
```

*reason:* `proof missing`

### F-039 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\alpha\notin\mathcal{A}_{t+1} \;\Longrightarrow\; \mathrm{retire}(\alpha)\in\Delta_t
\end{aligned}
$$

```latex
\begin{aligned}
\alpha\notin\mathcal{A}_{t+1} \;\Longrightarrow\; \mathrm{retire}(\alpha)\in\Delta_t
\end{aligned}
```

*reason:* `proof missing`

### F-040 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
E_t = E_t^{\mathrm{obs}} \;\cup\; E_t^{\mathrm{gen}}
\end{aligned}
$$

```latex
\begin{aligned}
E_t = E_t^{\mathrm{obs}} \;\cup\; E_t^{\mathrm{gen}}
\end{aligned}
```

*reason:* `proof missing`

### F-041 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
E_t^{\mathrm{gen}} = \{(u,v):\alpha_u\text{ chose }\alpha_v\}
\end{aligned}
$$

```latex
\begin{aligned}
E_t^{\mathrm{gen}} = \{(u,v):\alpha_u\text{ chose }\alpha_v\}
\end{aligned}
```

*reason:* `proof missing`

### F-042 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{CG}(\alpha) = \bigl(\text{adaptive }\pi\bigr) \;\land\; \bigl(\text{hard envelope }\mathcal{E}\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{CG}(\alpha) = \bigl(\text{adaptive }\pi\bigr) \;\land\; \bigl(\text{hard envelope }\mathcal{E}\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-043 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\forall\alpha :\quad \pi(\alpha)\in\mathcal{E}
\end{aligned}
$$

```latex
\begin{aligned}
\forall\alpha :\quad \pi(\alpha)\in\mathcal{E}
\end{aligned}
```

*reason:* `proof missing`

### F-044 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{V}_t(\tau) = \int_0^{\tau} \frac{\rho_t(\lambda)+\rho_t^{\mathrm{res}}(\lambda)}{1+\kappa_t(\lambda)+\kappa_t^{\mathrm{res}}(\lambda)} \,d\lambda
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{V}_t(\tau) = \int_0^{\tau} \frac{\rho_t(\lambda)+\rho_t^{\mathrm{res}}(\lambda)}{1+\kappa_t(\lambda)+\kappa_t^{\mathrm{res}}(\lambda)} \,d\lambda
\end{aligned}
```

*reason:* `proof missing`

### F-045 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
D_t = \mathcal{V}_t(\tau_2) - \mathcal{V}_t^{\mathrm{local}}
\end{aligned}
$$

```latex
\begin{aligned}
D_t = \mathcal{V}_t(\tau_2) - \mathcal{V}_t^{\mathrm{local}}
\end{aligned}
```

*reason:* `proof missing`

### F-046 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
N_{\max} = \exp\!\left(\frac{\tau_2}{\Lambda_0}\right)
\end{aligned}
$$

```latex
\begin{aligned}
N_{\max} = \exp\!\left(\frac{\tau_2}{\Lambda_0}\right)
\end{aligned}
```

*proof:* `zero_within_bound`

### F-047 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{reach}_t = \mathbf{1}\!\left[\lambda_{\min}(\mathcal{T}_t) \ge \varepsilon\,\rho(\mathcal{T}_t)\right]
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{reach}_t = \mathbf{1}\!\left[\lambda_{\min}(\mathcal{T}_t) \ge \varepsilon\,\rho(\mathcal{T}_t)\right]
\end{aligned}
```

*reason:* `proof missing`

### F-048 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
L(a) \le \tau_2
\end{aligned}
$$

```latex
\begin{aligned}
L(a) \le \tau_2
\end{aligned}
```

*reason:* `proof missing`

### F-049 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Loss}(x) = \begin{cases} \bot, & L(x)>\tau_2,\\ 0, & \text{otherwise} \end{cases}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Loss}(x) = \begin{cases} \bot, & L(x)>\tau_2,\\ 0, & \text{otherwise} \end{cases}
\end{aligned}
```

*proof:* `loss_is_decided`

### F-050 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Retry}(x) = 0 \quad\text{for every }x\text{ past }\tau_2
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Retry}(x) = 0 \quad\text{for every }x\text{ past }\tau_2
\end{aligned}
```

*proof:* `retry_is_zero`

### F-051 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{miss}(x) \;\Longrightarrow\; x\notin\mathcal{B}_{t+1}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{miss}(x) \;\Longrightarrow\; x\notin\mathcal{B}_{t+1}
\end{aligned}
```

*reason:* `proof missing`

### F-052 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
F(a) = \bigl(1-E_{\mathrm{log}}(a)\bigr) + \lambda\left[1-\frac{L(a)}{\tau_2}\right]_{+}
\end{aligned}
$$

```latex
\begin{aligned}
F(a) = \bigl(1-E_{\mathrm{log}}(a)\bigr) + \lambda\left[1-\frac{L(a)}{\tau_2}\right]_{+}
\end{aligned}
```

*proof:* `fitness_at_cutoff`

### F-053 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
a^{\star} = \arg\max_{a\in\mathcal{A}} F(a), \quad \text{s.t.}\quad \mathrm{size}(a)\le H,\; \mathrm{acc}(a)\ge\mathrm{acc}_0,\; L(a)\le\tau_2
\end{aligned}
$$

```latex
\begin{aligned}
a^{\star} = \arg\max_{a\in\mathcal{A}} F(a), \quad \text{s.t.}\quad \mathrm{size}(a)\le H,\; \mathrm{acc}(a)\ge\mathrm{acc}_0,\; L(a)\le\tau_2
\end{aligned}
```

*proof:* `argmax_dominates`

### F-054 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
t_g^{\star} = \arg\max_{t_g\in\mathcal{T}_{\mathrm{arch}}} \mathcal{V}_{t_g}(\tau_2), \quad \text{s.t.}\quad \mathrm{reach}(t_g)=1
\end{aligned}
$$

```latex
\begin{aligned}
t_g^{\star} = \arg\max_{t_g\in\mathcal{T}_{\mathrm{arch}}} \mathcal{V}_{t_g}(\tau_2), \quad \text{s.t.}\quad \mathrm{reach}(t_g)=1
\end{aligned}
```

*reason:* `proof missing`

### F-055 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\frac{\partial F}{\partial t_g} = \frac{\partial F}{\partial L(a)} \cdot \frac{\partial L(a)}{\partial \Lambda_0} \cdot \frac{\partial \Lambda_0}{\partial t_g}
\end{aligned}
$$

```latex
\begin{aligned}
\frac{\partial F}{\partial t_g} = \frac{\partial F}{\partial L(a)} \cdot \frac{\partial L(a)}{\partial \Lambda_0} \cdot \frac{\partial \Lambda_0}{\partial t_g}
\end{aligned}
```

*reason:* `proof missing`

### F-056 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{L} = \bigl(\mathcal{L}_{\mathrm{coh}},\; \mathcal{L}_{\mathrm{class}}\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{L} = \bigl(\mathcal{L}_{\mathrm{coh}},\; \mathcal{L}_{\mathrm{class}}\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-057 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\forall r\in\mathcal{L}_{\mathrm{coh}} :\quad \mathrm{deadline}(r)=\tau_r \;\land\; \mathrm{loss}(r)\text{ irreversible}
\end{aligned}
$$

```latex
\begin{aligned}
\forall r\in\mathcal{L}_{\mathrm{coh}} :\quad \mathrm{deadline}(r)=\tau_r \;\land\; \mathrm{loss}(r)\text{ irreversible}
\end{aligned}
```

*reason:* `proof missing`

### F-058 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{L}_{\mathrm{class}}\text{ recomputes every state from neighbors}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{L}_{\mathrm{class}}\text{ recomputes every state from neighbors}
\end{aligned}
```

*reason:* `proof missing`

### F-059 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{L}_{\mathrm{coh}}\text{ cannot function without } \mathcal{L}_{\mathrm{class}}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{L}_{\mathrm{coh}}\text{ cannot function without } \mathcal{L}_{\mathrm{class}}
\end{aligned}
```

*reason:* `proof missing`

### F-060 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{L}_{\mathrm{class}}\text{ is unaware of } \mathcal{L}_{\mathrm{coh}}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{L}_{\mathrm{class}}\text{ is unaware of } \mathcal{L}_{\mathrm{coh}}
\end{aligned}
```

*reason:* `proof missing`

### F-061 · App ![layer](https://img.shields.io/badge/layer-App-2da44e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Obs}(\mathcal{L}_{\mathrm{class}}) \cap \mathrm{Payload}(\mathcal{L}_{\mathrm{coh}}) = \emptyset
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Obs}(\mathcal{L}_{\mathrm{class}}) \cap \mathrm{Payload}(\mathcal{L}_{\mathrm{coh}}) = \emptyset
\end{aligned}
```

*reason:* `proof missing`

### F-062 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{align}} = \mathrm{Arr}(\mathcal{D})
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{align}} = \mathrm{Arr}(\mathcal{D})
\end{aligned}
```

*reason:* `proof missing`

### F-063 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Align}_{I}(\Gamma) \;\Longleftrightarrow\; \forall s\in\mathrm{dom}(\Gamma):\; I(\Gamma(s))=I(s)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Align}_{I}(\Gamma) \;\Longleftrightarrow\; \forall s\in\mathrm{dom}(\Gamma):\; I(\Gamma(s))=I(s)
\end{aligned}
```

*reason:* `proof missing`

### F-064 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{I} = \left\{ \Gamma\in\mathrm{Arr}(\mathcal{D}) : \mathrm{Align}_{I}(\Gamma) \right\}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{I} = \left\{ \Gamma\in\mathrm{Arr}(\mathcal{D}) : \mathrm{Align}_{I}(\Gamma) \right\}
\end{aligned}
```

*reason:* `proof missing`

### F-065 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{threshold}} = \mathsf{T}\diamond\mathsf{I}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{threshold}} = \mathsf{T}\diamond\mathsf{I}
\end{aligned}
```

*reason:* `proof missing`

### F-066 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{nesting}} = \mathsf{N}\diamond\mathsf{E}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{nesting}} = \mathsf{N}\diamond\mathsf{E}
\end{aligned}
```

*reason:* `proof missing`

### F-067 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{aggregation}} = \mathsf{C}\diamond\mathsf{O}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{aggregation}} = \mathsf{C}\diamond\mathsf{O}
\end{aligned}
```

*reason:* `proof missing`

### F-068 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{opacity}} = \mathsf{O}\diamond\mathsf{X}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{opacity}} = \mathsf{O}\diamond\mathsf{X}
\end{aligned}
```

*reason:* `proof missing`

### F-069 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{embedding}} = \mathsf{E}\diamond\mathsf{T}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{embedding}} = \mathsf{E}\diamond\mathsf{T}
\end{aligned}
```

*reason:* `proof missing`

### F-070 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{accumulation}} = \mathsf{I}\diamond\mathsf{C}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{accumulation}} = \mathsf{I}\diamond\mathsf{C}
\end{aligned}
```

*reason:* `proof missing`

### F-071 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{terminal}} = \mathsf{X}\diamond\mathsf{N}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{terminal}} = \mathsf{X}\diamond\mathsf{N}
\end{aligned}
```

*reason:* `proof missing`

### F-072 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{self}} = \mathsf{E}\diamond\mathsf{E}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{self}} = \mathsf{E}\diamond\mathsf{E}
\end{aligned}
```

*reason:* `proof missing`

### F-073 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathcal{A}_{\mathrm{align}} = \bigcup_{I\in\mathcal{I}} \mathcal{A}_{I}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{A}_{\mathrm{align}} = \bigcup_{I\in\mathcal{I}} \mathcal{A}_{I}
\end{aligned}
```

*reason:* `proof missing`

### F-074 · Align ![layer](https://img.shields.io/badge/layer-Align-fe7d37?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathcal{T}_{\mathrm{align}} : \mathcal{A}_{I_1} \times \mathcal{A}_{I_2} \to \mathcal{A}_{I_1\circ I_2}
\end{aligned}
$$

```latex
\begin{aligned}
\mathcal{T}_{\mathrm{align}} : \mathcal{A}_{I_1} \times \mathcal{A}_{I_2} \to \mathcal{A}_{I_1\circ I_2}
\end{aligned}
```

*proof:* `Align.compose`

### F-075 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathfrak{D} = \bigl(\mathsf{Syn},\;\mathsf{Sem},\;\mathsf{Met},\;\mathsf{App},\;\mathsf{Align},\;\mathsf{Gate}\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathfrak{D} = \bigl(\mathsf{Syn},\;\mathsf{Sem},\;\mathsf{Met},\;\mathsf{App},\;\mathsf{Align},\;\mathsf{Gate}\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-076 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\Delta\mathrm{ipc} = \mathrm{ipc}_{\mathrm{draw}} - \mathrm{ipc}_{\mathrm{local}} \ge \delta_{\mathrm{vpower}}
\end{aligned}
$$

```latex
\begin{aligned}
\Delta\mathrm{ipc} = \mathrm{ipc}_{\mathrm{draw}} - \mathrm{ipc}_{\mathrm{local}} \ge \delta_{\mathrm{vpower}}
\end{aligned}
```

*reason:* `proof missing`

### F-077 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\Delta\mathrm{bw} = \mathrm{bw}_{\mathrm{draw}} - \mathrm{bw}_{\mathrm{local}} \ge \delta_{\mathrm{vpower}}
\end{aligned}
$$

```latex
\begin{aligned}
\Delta\mathrm{bw} = \mathrm{bw}_{\mathrm{draw}} - \mathrm{bw}_{\mathrm{local}} \ge \delta_{\mathrm{vpower}}
\end{aligned}
```

*reason:* `proof missing`

### F-078 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{AT} = \bigl(m_{\mathrm{draw}}-m_{\mathrm{local}}\bigr) \ge \delta
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{AT} = \bigl(m_{\mathrm{draw}}-m_{\mathrm{local}}\bigr) \ge \delta
\end{aligned}
```

*reason:* `proof missing`

### F-079 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Discovery} = \mu X.\; X \;\cup\; \mathrm{Enum}_{\le n}(\Sigma) \;\cup\; \mathrm{LeanProve}(X) \;\cup\; \mathrm{Witness}(X)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Discovery} = \mu X.\; X \;\cup\; \mathrm{Enum}_{\le n}(\Sigma) \;\cup\; \mathrm{LeanProve}(X) \;\cup\; \mathrm{Witness}(X)
\end{aligned}
```

*proof:* `Discovery.second_round_adds_nothing`

### F-080 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{NewAlignment} = \Gamma\notin X \;\land\; \mathrm{Align}_{I}(\Gamma) \;\land\; \mathrm{Gate}(\Gamma)=1
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{NewAlignment} = \Gamma\notin X \;\land\; \mathrm{Align}_{I}(\Gamma) \;\land\; \mathrm{Gate}(\Gamma)=1
\end{aligned}
```

*reason:* `proof missing`

### F-081 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Next} = \mathrm{Select}\bigl(\mathrm{Discovery}\setminus X\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Next} = \mathrm{Select}\bigl(\mathrm{Discovery}\setminus X\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-082 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
r = \bigl(\mathrm{id},\; \mathrm{layer},\; \mathrm{chain},\; \mathrm{invariant},\; \mathrm{witness},\; \mathrm{status},\; \mathrm{reason}\bigr)
\end{aligned}
$$

```latex
\begin{aligned}
r = \bigl(\mathrm{id},\; \mathrm{layer},\; \mathrm{chain},\; \mathrm{invariant},\; \mathrm{witness},\; \mathrm{status},\; \mathrm{reason}\bigr)
\end{aligned}
```

*reason:* `proof missing`

### F-083 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{adm}(c) = \mathbf{1}\!\left[ E(c)=4 \;\land\; R(\pi_c)=1 \;\land\; \exists r\in H: r.n=c \;\land\; r.v\neq\bot \right]
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{adm}(c) = \mathbf{1}\!\left[ E(c)=4 \;\land\; R(\pi_c)=1 \;\land\; \exists r\in H: r.n=c \;\land\; r.v\neq\bot \right]
\end{aligned}
```

*proof:* `Admission.adm_monotone`

### F-084 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
R(\pi)=1 \;\Longleftrightarrow\; \exists s_1,s_2\in\mathrm{Seeds}: \bigl|\beta(\pi(s_1))-\beta(\pi(s_2))\bigr| \le\varepsilon
\end{aligned}
$$

```latex
\begin{aligned}
R(\pi)=1 \;\Longleftrightarrow\; \exists s_1,s_2\in\mathrm{Seeds}: \bigl|\beta(\pi(s_1))-\beta(\pi(s_2))\bigr| \le\varepsilon
\end{aligned}
```

*reason:* `proof missing`

### F-085 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
E(c) \in\{0,1,2,3,4\}
\end{aligned}
$$

```latex
\begin{aligned}
E(c) \in\{0,1,2,3,4\}
\end{aligned}
```

*reason:* `proof missing`

### F-086 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{adm}(c) \;\Longleftrightarrow\; E(c)=4 \;\land\; R(\pi_c)=1 \;\land\; \exists r\in H: r.n=c\land r.v\neq\bot
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{adm}(c) \;\Longleftrightarrow\; E(c)=4 \;\land\; R(\pi_c)=1 \;\land\; \exists r\in H: r.n=c\land r.v\neq\bot
\end{aligned}
```

*reason:* `proof missing`

### F-087 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{rumor}(c) \;\Longleftrightarrow\; \neg\exists r\in H: r.n=c\land r.v\neq\bot
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{rumor}(c) \;\Longleftrightarrow\; \neg\exists r\in H: r.n=c\land r.v\neq\bot
\end{aligned}
```

*reason:* `proof missing`

### F-088 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
H = \{(n_k,v_k,e_k)\}_{k=1}^{m}
\end{aligned}
$$

```latex
\begin{aligned}
H = \{(n_k,v_k,e_k)\}_{k=1}^{m}
\end{aligned}
```

*reason:* `proof missing`

### F-089 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\forall k :\quad (v_k\neq\bot)\lor(e_k\neq\bot)
\end{aligned}
$$

```latex
\begin{aligned}
\forall k :\quad (v_k\neq\bot)\lor(e_k\neq\bot)
\end{aligned}
```

*reason:* `proof missing`

### F-090 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\sigma_{t+1} = \Phi(\sigma_t,\Delta_t)
\end{aligned}
$$

```latex
\begin{aligned}
\sigma_{t+1} = \Phi(\sigma_t,\Delta_t)
\end{aligned}
```

*reason:* `proof missing`

### F-091 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Loss}(x)=\bot \;\Longleftrightarrow\; L(x)>\tau
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Loss}(x)=\bot \;\Longleftrightarrow\; L(x)>\tau
\end{aligned}
```

*reason:* `proof missing`

### F-092 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{hard}(\kappa) \;\Longleftrightarrow\; \neg\kappa\Rightarrow\mathrm{Loss}=\bot
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{hard}(\kappa) \;\Longleftrightarrow\; \neg\kappa\Rightarrow\mathrm{Loss}=\bot
\end{aligned}
```

*reason:* `proof missing`

### F-093 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{soft}(\kappa) \;\Longleftrightarrow\; \neg\kappa\Rightarrow\mathrm{Penalty}>0
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{soft}(\kappa) \;\Longleftrightarrow\; \neg\kappa\Rightarrow\mathrm{Penalty}>0
\end{aligned}
```

*reason:* `proof missing`

### F-094 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{dead}(\mathcal{B}) \;\Longleftrightarrow\; \partial S=\emptyset \;\land\; \mathrm{activity}(\mathcal{B})=0
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{dead}(\mathcal{B}) \;\Longleftrightarrow\; \partial S=\emptyset \;\land\; \mathrm{activity}(\mathcal{B})=0
\end{aligned}
```

*proof:* `dead_iff_both_zero`

### F-095 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{alive}(S) \;\Longleftrightarrow\; \neg\mathrm{dead}(\mathcal{B})
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{alive}(S) \;\Longleftrightarrow\; \neg\mathrm{dead}(\mathcal{B})
\end{aligned}
```

*proof:* `alive_iff_not_dead`

### F-096 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{verify}(\tau)=1 \;\Longleftrightarrow\; \text{under }I_t: \mathrm{miss\_rate}(L\le\tau)\le\varepsilon
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{verify}(\tau)=1 \;\Longleftrightarrow\; \text{under }I_t: \mathrm{miss\_rate}(L\le\tau)\le\varepsilon
\end{aligned}
```

*reason:* `proof missing`

### F-097 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{Attr}(\mathcal{B}) = \lim_{n\to\infty}I^n(\mathcal{B})
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{Attr}(\mathcal{B}) = \lim_{n\to\infty}I^n(\mathcal{B})
\end{aligned}
```

*reason:* `proof missing`

### F-098 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{FailModes} = \{ \mathrm{deadline\_refused},\; \mathrm{power\_unmeasured},\; \mathrm{transport\_unreachable},\; \mathrm{no\_admissible\_genome},\; \mathrm{perf\_unavailable} \}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{FailModes} = \{ \mathrm{deadline\_refused},\; \mathrm{power\_unmeasured},\; \mathrm{transport\_unreachable},\; \mathrm{no\_admissible\_genome},\; \mathrm{perf\_unavailable} \}
\end{aligned}
```

*proof:* `failmodes_nodup`

### F-099 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{adopt}(S)=1 \;\Longleftrightarrow\; \forall s\in\mathrm{Sym}: \beta_S(s)\neq\bot \;\lor\; s\in\mathrm{unbound}(S)\text{ reported}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{adopt}(S)=1 \;\Longleftrightarrow\; \forall s\in\mathrm{Sym}: \beta_S(s)\neq\bot \;\lor\; s\in\mathrm{unbound}(S)\text{ reported}
\end{aligned}
```

*proof:* `adopt_of_all_accounted`

### F-100 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{adopt\_one}(S,c) = \text{add row }r=(c,v,e)\text{ to }H
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{adopt\_one}(S,c) = \text{add row }r=(c,v,e)\text{ to }H
\end{aligned}
```

*proof:* `adopt_one_preserves`

### F-101 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
D = \{\mathrm{RG},\mathrm{ER},\mathrm{PB},\mathrm{SL},\mathrm{II},\mathrm{CC},\mathrm{AM},\mathrm{TM},\mathrm{OE},\mathrm{RH}\}
\end{aligned}
$$

```latex
\begin{aligned}
D = \{\mathrm{RG},\mathrm{ER},\mathrm{PB},\mathrm{SL},\mathrm{II},\mathrm{CC},\mathrm{AM},\mathrm{TM},\mathrm{OE},\mathrm{RH}\}
\end{aligned}
```

*proof:* `names_are_ten`

### F-102 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{exp} : D \to \Sigma^{*}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{exp} : D \to \Sigma^{*}
\end{aligned}
```

*proof:* `exp_def`

### F-103 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\forall d \in D :\quad \mathrm{def}(d) =_{\mathrm{def}} \mathrm{exp}(d)
\end{aligned}
$$

```latex
\begin{aligned}
\forall d \in D :\quad \mathrm{def}(d) =_{\mathrm{def}} \mathrm{exp}(d)
\end{aligned}
```

*proof:* `exp_injective`

### F-104 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{RG} := \mathsf{T} \qquad \mathrm{ER} := \mathsf{O} \qquad \mathrm{AM} := \mathsf{E} \qquad \mathrm{RH} := \mathsf{X}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{RG} := \mathsf{T} \qquad \mathrm{ER} := \mathsf{O} \qquad \mathrm{AM} := \mathsf{E} \qquad \mathrm{RH} := \mathsf{X}
\end{aligned}
```

*proof:* `RG_def`

### F-105 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{PB} := \mathsf{N}\circ\mathsf{N} \quad \mathrm{SL} := \mathsf{N}\circ\mathsf{I} \quad \mathrm{II} := \mathsf{O}\circ\mathsf{O} \quad \mathrm{CC} := \mathsf{T}\circ\mathsf{T}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{PB} := \mathsf{N}\circ\mathsf{N} \quad \mathrm{SL} := \mathsf{N}\circ\mathsf{I} \quad \mathrm{II} := \mathsf{O}\circ\mathsf{O} \quad \mathrm{CC} := \mathsf{T}\circ\mathsf{T}
\end{aligned}
```

*proof:* `PB_def`

### F-106 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{TM} := \mathsf{O}\circ\mathsf{I} \qquad \mathrm{OE} := \mathsf{I}\circ\mathsf{N}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{TM} := \mathsf{O}\circ\mathsf{I} \qquad \mathrm{OE} := \mathsf{I}\circ\mathsf{N}
\end{aligned}
```

*proof:* `TM_def`

### F-107 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{R} := \mathrm{RG}\circ\mathrm{ER}\circ\mathrm{PB}\circ\mathrm{SL}\circ\mathrm{II}\circ\mathrm{CC}\circ\mathrm{AM}\circ\mathrm{TM}\circ\mathrm{OE}\circ\mathrm{RH}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{R} := \mathrm{RG}\circ\mathrm{ER}\circ\mathrm{PB}\circ\mathrm{SL}\circ\mathrm{II}\circ\mathrm{CC}\circ\mathrm{AM}\circ\mathrm{TM}\circ\mathrm{OE}\circ\mathrm{RH}
\end{aligned}
```

*proof:* `R_is_composed`

### F-108 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{R} \equiv \mathsf{T}\circ\mathsf{O}\circ\mathsf{N}\circ\mathsf{N}\circ\mathsf{N}\circ\mathsf{I}\circ\mathsf{O}\circ\mathsf{O}\circ\mathsf{T}\circ\mathsf{T}\circ\mathsf{E}\circ\mathsf{O}\circ\mathsf{I}\circ\mathsf{I}\circ\mathsf{N}\circ\mathsf{X}
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{R} \equiv \mathsf{T}\circ\mathsf{O}\circ\mathsf{N}\circ\mathsf{N}\circ\mathsf{N}\circ\mathsf{I}\circ\mathsf{O}\circ\mathsf{O}\circ\mathsf{T}\circ\mathsf{T}\circ\mathsf{E}\circ\mathsf{O}\circ\mathsf{I}\circ\mathsf{I}\circ\mathsf{N}\circ\mathsf{X}
\end{aligned}
```

*proof:* `R_expands`

### F-109 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\forall d_1 \ne d_2 \in D :\quad \mathrm{exp}(d_1) \ne \mathrm{exp}(d_2)
\end{aligned}
$$

```latex
\begin{aligned}
\forall d_1 \ne d_2 \in D :\quad \mathrm{exp}(d_1) \ne \mathrm{exp}(d_2)
\end{aligned}
```

*proof:* `RG_ne_ER`

### F-110 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathrm{coherent}(\Gamma) \iff \mathrm{ordered}(\Gamma) \land \mathrm{spatial}(\Gamma) \land \mathrm{phase}(\Gamma)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{coherent}(\Gamma) \iff \mathrm{ordered}(\Gamma) \land \mathrm{spatial}(\Gamma) \land \mathrm{phase}(\Gamma)
\end{aligned}
```

*proof:* `a_coherent_field_exists`

### F-111 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\Phi_{\mathrm{coil}} : \mathsf{Chain} \to \mathsf{Field}
\end{aligned}
$$

```latex
\begin{aligned}
\Phi_{\mathrm{coil}} : \mathsf{Chain} \to \mathsf{Field}
\end{aligned}
```

*proof:* `phi_coil_pattern`

### F-112 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{RG}(\Gamma)=1 \iff \mathrm{coherent}(\Gamma)
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{RG}(\Gamma)=1 \iff \mathrm{coherent}(\Gamma)
\end{aligned}
```

*reason:* `proof missing`

### F-113 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\mathsf{X} \notin \Gamma \;\land\; \mathrm{coherent}(\Gamma) \;\Longrightarrow\; \mathrm{coherent}(\Gamma \circ \mathsf{R})
\end{aligned}
$$

```latex
\begin{aligned}
\mathsf{X} \notin \Gamma \;\land\; \mathrm{coherent}(\Gamma) \;\Longrightarrow\; \mathrm{coherent}(\Gamma \circ \mathsf{R})
\end{aligned}
```

*proof:* `replicator_preserves_coherence`

### F-114 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-4-2da44e?style=for-the-badge) ![proof](https://img.shields.io/badge/proof-lean-d4a017?style=for-the-badge)

$$
\begin{aligned}
\neg\mathrm{coherent}(\Gamma) \implies \mathrm{scrambled}(\Gamma) \lor \mathrm{merged}(\Gamma) \lor \mathrm{failed\_reconstruction}(\Gamma)
\end{aligned}
$$

```latex
\begin{aligned}
\neg\mathrm{coherent}(\Gamma) \implies \mathrm{scrambled}(\Gamma) \lor \mathrm{merged}(\Gamma) \lor \mathrm{failed\_reconstruction}(\Gamma)
\end{aligned}
```

*proof:* `scrambled_exists`

### F-115 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{buffer}(\Gamma) = (\mathrm{ordered\_pattern},\ \mathrm{spatial\_coords},\ \mathrm{phase})
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{buffer}(\Gamma) = (\mathrm{ordered\_pattern},\ \mathrm{spatial\_coords},\ \mathrm{phase})
\end{aligned}
```

*reason:* `proof missing`

### F-116 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{RG} : \text{Reconstruction gate} \qquad \mathrm{ER} : \text{Error reporter}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{RG} : \text{Reconstruction gate} \qquad \mathrm{ER} : \text{Error reporter}
\end{aligned}
```

*reason:* `proof missing`

### F-117 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{PB} : \text{Pattern buffer} \qquad \mathrm{SL} : \text{Sequence lock}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{PB} : \text{Pattern buffer} \qquad \mathrm{SL} : \text{Sequence lock}
\end{aligned}
```

*reason:* `proof missing`

### F-118 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{II} : \text{Interleave isolator} \qquad \mathrm{CC} : \text{Cross-checker}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{II} : \text{Interleave isolator} \qquad \mathrm{CC} : \text{Cross-checker}
\end{aligned}
```

*reason:* `proof missing`

### F-119 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{AM} : \text{Alignment maintainer} \qquad \mathrm{TM} : \text{Tracking monitor}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{AM} : \text{Alignment maintainer} \qquad \mathrm{TM} : \text{Tracking monitor}
\end{aligned}
```

*reason:* `proof missing`

### F-120 · Gate ![layer](https://img.shields.io/badge/layer-Gate-cf222e?style=for-the-badge) ![E](https://img.shields.io/badge/E-3-cf222e?style=for-the-badge)

$$
\begin{aligned}
\mathrm{OE} : \text{Order enforcer} \qquad \mathrm{RH} : \text{Recovery handler}
\end{aligned}
$$

```latex
\begin{aligned}
\mathrm{OE} : \text{Order enforcer} \qquad \mathrm{RH} : \text{Recovery handler}
\end{aligned}
```

*reason:* `proof missing`

## Alignment system

Nine D&D cells over two predicates.

$$\mathrm{Align}_I(\Gamma)\in\{-1,0,+1\},\quad \Delta V(\Gamma)\in\{-1,0,+1\}$$

- ![LG](https://img.shields.io/badge/LG-LG-fe7d37?style=for-the-badge)
- ![NG](https://img.shields.io/badge/NG-NG-fe7d37?style=for-the-badge)
- ![CG](https://img.shields.io/badge/CG-CG-fe7d37?style=for-the-badge)
- ![LN](https://img.shields.io/badge/LN-LN-fe7d37?style=for-the-badge)
- ![TN](https://img.shields.io/badge/TN-TN-fe7d37?style=for-the-badge)
- ![CN](https://img.shields.io/badge/CN-CN-fe7d37?style=for-the-badge)
- ![LE](https://img.shields.io/badge/LE-LE-fe7d37?style=for-the-badge)
- ![NE](https://img.shields.io/badge/NE-NE-fe7d37?style=for-the-badge)
- ![CE](https://img.shields.io/badge/CE-CE-fe7d37?style=for-the-badge)

## Darkfiniyn

Federated tool: `status-z/darkfiniyn`. Run `darkfiniyn mcp` and `darkfiniyn detect <repo>`.

## Legacy

`legacy/` holds the old algebra scaffold. Unverified. Rumor.

## Reproduce

```sh
make gate      # regenerate gates/status.json

make readme    # regenerate this file from the gate
```

CI fails when `make readme` changes this file, so the README cannot drift from the gate.
