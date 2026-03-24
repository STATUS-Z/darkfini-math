# Type-theoretic semantics

`Sem_type` reads a chain as a type derivation.

```latex
\mathsf{Sem}_{\mathrm{type}} : \mathsf{Chain}\to\mathsf{Type}
```

## Reading

Each operator is a unary type constructor. A chain `[op_1, …, op_n]` denotes the
iterated type `op_1 (op_2 (… (op_n ⊤)))`, where `⊤` is the unit world.

## Why this is one of four

`Sem_type` is total and syntax-directed: it consumes only the chain. The other
three readings consume the same chain and produce a category, a tree, and a
modal formula respectively. No reading is privileged; see
`metamathematics/foundations.md`.

## Gate row

- id: `SEM-TYPE`
- layer: `semantics`
- formulas: `F-013`
- verified: see `gates/status.json`
