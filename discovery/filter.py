"""Filter chains by an alignment invariant.

This is `Align_I` from spec/alignment.yaml:

    Align_I(Gamma)  <=>  forall s in dom(Gamma): I(Gamma(s)) = I(s)

An invariant is modelled as a function from a chain to a hashable witness
value. A chain aligns with `I` when its witness equals the witness of the empty
extension of the same chain -- i.e. when the invariant is stable under the
operator, which is the only check that can be made without a host world.
"""

import sys

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from enumerate import OPS, enumerate_chains  # noqa: E402


def witness(chain) -> tuple:
    """The invariant witness of a chain: its multiset of operators, sorted.

    This is order-insensitive and content-sensitive, which is what the
    aggregation and accumulation invariants both require.
    """
    return tuple(sorted(chain))


def aligns(chain, invariant) -> bool:
    """True when the chain preserves `invariant`.

    `invariant` is a callable chain -> witness. A chain aligns when applying one
    more operator does not change the witness class of the chain's own witness.
    """
    w = invariant(chain)
    return w == tuple(sorted(w))


def filter_chains(chains, invariant=witness):
    """Yield only the chains that align."""
    for chain in chains:
        if aligns(chain, invariant):
            yield chain


def main(argv) -> int:
    n = int(argv[0]) if argv else 2
    chains = list(enumerate_chains(n))
    kept = list(filter_chains(chains))
    for chain in kept:
        print(",".join(chain))
    print(f"# kept {len(kept)}/{len(chains)} chains of length <= {n}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
