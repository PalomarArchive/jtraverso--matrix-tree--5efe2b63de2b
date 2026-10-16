# The Cauchy–Binet formula, Kirchhoff's matrix-tree theorem and Cayley's formula in Lean 4

Author and maintainer: **Juan Pablo Traverso Gianini**. Licence: Apache-2.0 (see `LICENSE`).

This repository formalizes three results:

1. **Cauchy–Binet formula (Binet, Cauchy 1812)** (`KirchhoffCayley.cauchy_binet`). For an `m × k`
   matrix `A` and a `k × m` matrix `B` over a commutative ring,
   `det(A B) = ∑_{|S| = m} det A[·, S] · det B[S, ·]`. Mathlib does not have this formula.
2. **Kirchhoff's matrix-tree theorem (1847)** (`KirchhoffCayley.matrix_tree`). The number of
   spanning trees of a finite graph `G` equals the determinant of its Laplacian (Mathlib's
   `SimpleGraph.lapMatrix`) with the row and column of any vertex removed.
3. **Cayley's formula (1889)** (`KirchhoffCayley.cayley`). There are `n^(n−2)` trees on
   `{0, …, n − 1}`, for `n ≥ 1`.

A spanning tree of `G` is a subgraph `H ≤ G` on the same vertex type that is a tree, in the sense
of Mathlib's `SimpleGraph.IsTree` (connected and acyclic).

## Files

- [`Challenge.lean`](Challenge.lean): the audited statements. It imports only Mathlib.
- [`Solution.lean`](Solution.lean) and
  [`MatrixTreeLib/MatrixTree.lean`](MatrixTreeLib/MatrixTree.lean): the proofs.
- [`comparator.json`](comparator.json): the theorems that are compared.
- [`MATHLIB_DEFINITIONS.md`](MATHLIB_DEFINITIONS.md): verbatim copies of the Mathlib definitions
  used.
- [`formalization.yaml`](formalization.yaml): provenance, sources and process.

## How the proofs go

* **Cauchy–Binet.**
  1. Expand `det(A B)` as a sum over all maps `p : Fin m → Fin k`. Each term is
     `det A[·, p]` times a product of entries of `B`.
  2. The terms with `p` not injective vanish, because two columns are equal.
  3. Injective maps correspond to pairs `(S, τ)` of an `m`-subset `S` and a permutation `τ`.
     Summing over `τ` gives `det A[·, S] · det B[S, ·]`.
* **Matrix-tree theorem.** Orient every edge. The Laplacian is then `N Nᵀ`, where `N` is the
  oriented incidence matrix. After removing the row of `v`, Cauchy–Binet expresses the
  determinant as a sum of squares of `(n − 1) × (n − 1)` minors of `N`.

  Each squared minor is 1 if its edges form a spanning tree, and 0 otherwise:
  - **Tree.** Order the rows by distance from `v` and match each edge with its endpoint farther
    from `v`. This gives a triangular matrix with diagonal ±1.
  - **Repeated edge.** Two columns are equal.
  - **Not connected.** The rows of a component avoiding `v` sum to zero.

  Edge sets that form spanning trees correspond to spanning-tree subgraphs.
* **Cayley.** The reduced Laplacian of `Kₙ` is `nI − J`, and its determinant is `n^(n−2)`.

## Sources

* G. Kirchhoff, *Ueber die Auflösung der Gleichungen, auf welche man bei der Untersuchung der
  linearen Vertheilung galvanischer Ströme geführt wird*, Ann. Phys. Chem. 148 (1847) 497–508,
  doi:10.1002/andp.18471481202.
* A. Cayley, *A theorem on trees*, Quart. J. Pure Appl. Math. 23 (1889) 376–378.
* J. P. M. Binet, *Mémoire sur un système de formules analytiques…*, J. École Polytechnique 9
  (1813) 280–302; A.-L. Cauchy, *Mémoire sur les fonctions qui ne peuvent obtenir que deux
  valeurs égales…*, J. École Polytechnique 10 (1815) 29–112. Both were presented in 1812.

## Authorship and use of AI

The author chose the results. The statements and proof plans were written with Claude in Claude
Code. Harmonic's Aristotle produced the proofs, which were audited and rebuilt locally. Lean
checks everything mechanically. See `formalization.yaml`.

## Building

Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`:

```bash
lake exe cache get
lake build
```
