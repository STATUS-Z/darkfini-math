# The Darkfini Type System

The class has seven type constructors. Each is a unary operator on worlds.

| Type | Kind signature | Axiom | Reading |
|---|---|---|---|
| `T` | `T : threshold` | AX-1 | dose crossing a critical point |
| `N` | `N : nesting` | AX-2 | a world properly inside a world |
| `C` | `C : aggregation` | AX-3 | parallel worlds summed |
| `O` | `O : opacity` | AX-4 | a world with no non-trivial stabilizer |
| `E` | `E : embedding` | AX-5 | an element inside a world that drives it |
| `I` | `I : accumulation` | AX-6 | a world as a composition of increments |
| `X` | `X : termination` | AX-7 | an exit-free limit world |

## Typing rule

Only well-typed chains compose. A chain `[op_1, …, op_n]` is well-typed when

```latex
\mathrm{chain} : \mathsf{A} \to \mathsf{B} \quad\Longleftrightarrow\quad
\forall k : \mathrm{codomain}(op_k) = \mathrm{domain}(op_{k+1})
```

with the outer endpoints `A = domain(op_1)` and `B = codomain(op_n)`.

The harness enforces the weak form of this rule: every symbol in a chain must be
one of the seven, and the chain must be non-empty. Domain/codomain agreement is
recorded in `spec/operators.yaml` and checked there.

## Gate row

- id: `CLASS-TYPES`
- family: `T N C O E I X`
- verified: see `gates/status.json`
