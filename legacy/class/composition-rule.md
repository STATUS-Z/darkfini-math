# The Composition Rule

A Darkfini object is a finite chain of the seven operators. Composition is
associative and closed on the class.

```latex
\frac{
\Gamma_1 : \mathsf{T} \to \mathsf{N} \quad
\Gamma_2 : \mathsf{N} \to \mathsf{C} \quad \dots \quad
\Gamma_7 : \mathsf{X} \to \bot
}{
\Gamma_7 \circ \dots \circ \Gamma_1 : \mathsf{T} \to \bot
}
```

## Reading

- The premises are the seven operators, each typed by the axiom it comes from.
- The conclusion is the full chain, typed end to end.
- The rule is a schema: any well-typed sub-chain of length `n` composes by the
  same pattern.

## Closure

`Darkfini` is closed under composition: the composite of two Darkfini objects is
a Darkfini object. Closure is what makes the class an algebra rather than a list.

## Gate row

- id: `CLASS-COMPOSITION`
- family: `T N C O E I X`
- verified: see `gates/status.json`
