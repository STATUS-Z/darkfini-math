# Categorical semantics

`Sem_cat` reads the class as the free monad over the coproduct of the seven
endofunctors.

## The functor

```latex
F = \mathsf{T} + \mathsf{N} + \mathsf{C} + \mathsf{O} + \mathsf{E} + \mathsf{I}, \qquad \mathsf{Darkfini}_{\mathrm{cat}} = \mu X.\, \bigl(1+F(X)\bigr)
```

## Reading

The initial algebra of `1 + F` is exactly the type of finite chains: `1` is the
empty chain, and `F(X)` prepends one operator. The free monad gives the
substitution structure, which is composition.

`X` (termination) appears in the operadic reading as the nullary generator and
in the chain grammar as the terminal case; in the functor sum it is absorbed
into `1`, because a terminal world is the unit of the chain.

```latex
\mathsf{Sem}_{\mathrm{cat}} : \mathcal{C}\to\mathcal{C}
```

## Gate row

- id: `SEM-CAT`
- layer: `semantics`
- formulas: `F-014`, `F-018`
- verified: see `gates/status.json`
