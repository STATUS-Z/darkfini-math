"""Enumerate Darkfini chains up to a given length.

This is the `Enum_{<= n}(Sigma)` term of the discovery operator:

    Discovery = mu X. X  u  Enum_{<=n}(Sigma)  u  LeanProve(X)  u  Witness(X)

A chain is a non-empty tuple of operator symbols. Enumeration is by length, then
lexicographically by symbol, so the output is deterministic and re-runnable.
"""

import itertools
import sys

OPS = ("T", "N", "C", "O", "E", "I", "X")


def enumerate_chains(n: int):
    """Yield every chain of length 1..n over OPS, in deterministic order."""
    if n < 1:
        return
    for length in range(1, n + 1):
        for chain in itertools.product(OPS, repeat=length):
            yield chain


def count(n: int) -> int:
    """Number of chains of length 1..n: sum of 7^k."""
    return sum(len(OPS) ** k for k in range(1, n + 1))


def main(argv) -> int:
    n = int(argv[0]) if argv else 2
    if n < 1:
        print("length must be >= 1", file=sys.stderr)
        return 1
    for chain in enumerate_chains(n):
        print(",".join(chain))
    print(f"# {count(n)} chains of length <= {n}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
