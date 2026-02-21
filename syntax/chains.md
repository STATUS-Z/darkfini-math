# Chains — the grammar of composition

A Darkfini object is a finite chain over the seven generators.

## Grammar

```latex
\mathsf{Chain} ::= \epsilon \mid \mathsf{T}\,\mathsf{Chain} \mid \mathsf{N}\,\mathsf{Chain} \mid \mathsf{C}\,\mathsf{Chain} \mid \mathsf{O}\,\mathsf{Chain} \mid \mathsf{E}\,\mathsf{Chain} \mid \mathsf{I}\,\mathsf{Chain} \mid \mathsf{X}
```

## Encoding

A chain is written `[op_1, …, op_n]` — a non-empty list of symbols drawn from
`{T, N, C, O, E, I, X}`. The empty chain `ε` is admitted by the grammar and
rejected by the gate: a Darkfini object must denote at least one operator.

## Composition

```latex
x,y\in\mathsf{Darkfini} \;\Longrightarrow\; x\circ y\in\mathsf{Darkfini}
```

Composition is concatenation of chains. It is associative, and it is closed on
the class.

## Gate row

- id: `SYN-CHAINS`
- layer: `syntax`
- formulas: `F-009`, `F-011`
- verified: see `gates/status.json`
