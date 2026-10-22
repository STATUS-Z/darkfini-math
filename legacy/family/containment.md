# Family — Containment

The nesting family: worlds that are proper subworlds of other worlds, with total
indistinguishability from the inside.

## Objects

Pairs `(σ, f(σ))` with `f(σ) ⊂ σ` and `indist(f(σ), σ) = 1`. The family is closed
under iterated nesting `f^n(σ)`.

## Theorems

- `HiddenDepth` — depth is unobservable from within any level.
- `ContainmentSelfSimilarity` — each level is fully furnished; the inner world
  has no visible seam.
- `NestingClosure` — nesting composes without losing indistinguishability.

## Compositions

- `N` alone: one level of containment.
- `N ∘ N`: nesting inside nesting, arbitrarily deep.
- `N ∘ X`: a nested world whose innermost level is exit-free.

## Gate row

- id: `FAM-N`
- family: `N`
- verified: see `gates/status.json`
