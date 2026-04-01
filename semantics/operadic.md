# Operadic semantics

`Sem_op` reads a chain as a tree in the free operad on seven generators.

## The operad

```latex
\mathcal{D} = \mathrm{FreeOperad}\bigl(\mathsf{T},\mathsf{N},\mathsf{C},\mathsf{O},\mathsf{E},\mathsf{I},\mathsf{X}\bigr), \qquad \mathsf{Chain} = \mathrm{Tree}(\mathcal{D})
```

## Reading

Where the categorical reading flattens a chain to a list, the operadic reading
keeps its branching. An operator of arity `n` is an `n`-ary node; the seven
generators of this spec are unary except `X`, which is nullary.

```latex
\mathsf{Sem}_{\mathrm{op}} : \mathsf{Tree}\to\mathsf{Tree}
```

## Why both readings exist

The categorical reading answers "what is a chain?" and the operadic reading
answers "how do chains nest?". They agree on linear chains and differ on
branching ones. Both are admitted; neither is derived from the other.

## Gate row

- id: `SEM-OP`
- layer: `semantics`
- formulas: `F-015`, `F-019`
- verified: see `gates/status.json`
