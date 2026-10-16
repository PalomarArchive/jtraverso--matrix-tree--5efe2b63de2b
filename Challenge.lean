/-
Copyright (c) 2026 Juan Pablo Traverso Gianini. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juan Pablo Traverso Gianini
-/
module

public import Mathlib

/-!
# The Cauchy–Binet formula, Kirchhoff's matrix-tree theorem and Cayley's formula

* `KirchhoffCayley.cauchy_binet`: **Cauchy–Binet formula (1812).** For an `m × k` matrix `A` and a
  `k × m` matrix `B` over a commutative ring, `det (A B)` is the sum, over the `m`-element subsets
  `S` of the column indices of `A`, of `det A[·, S] · det B[S, ·]`.
* `KirchhoffCayley.matrix_tree`: **Kirchhoff's matrix-tree theorem (1847).** The number of spanning
  trees of a finite graph `G` equals the determinant of its Laplacian matrix (Mathlib's
  `SimpleGraph.lapMatrix`) with the row and column of any vertex `v` removed.
* `KirchhoffCayley.cayley`: **Cayley's formula (1889).** There are `n ^ (n - 2)` trees on the vertex set
  `{0, …, n - 1}` for `n ≥ 1`.

A spanning tree of `G` is a subgraph `H ≤ G` on the same vertex type which is a tree (Mathlib's
`SimpleGraph.IsTree`: connected and acyclic).

The Mathlib definitions used in these statements are reproduced verbatim, with file and line at the
pinned Mathlib revision, in `MATHLIB_DEFINITIONS.md` at the root of this repository.
-/

@[expose] public section

open SimpleGraph Matrix Finset

namespace KirchhoffCayley

/-- **Cauchy–Binet formula.** `det (A * B) = ∑_{|S| = m} det A[·, S] * det B[S, ·]`, where the
columns of `A` and the rows of `B` indexed by `S` are taken in increasing order. -/
theorem cauchy_binet {R : Type*} [CommRing R] {m k : ℕ} (A : Matrix (Fin m) (Fin k) R)
    (B : Matrix (Fin k) (Fin m) R) :
    (A * B).det = ∑ S : {S : Finset (Fin k) // S.card = m},
      (A.submatrix id (S.1.orderEmbOfFin S.2)).det *
        (B.submatrix (S.1.orderEmbOfFin S.2) id).det := by
  sorry

/-- **Kirchhoff's matrix-tree theorem.** The number of spanning trees of a finite graph is the
determinant of its Laplacian with the row and column of any vertex removed. -/
theorem matrix_tree {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (v : V) :
    (Nat.card {H : SimpleGraph V // H ≤ G ∧ H.IsTree} : ℤ) =
      ((G.lapMatrix ℤ).submatrix (Subtype.val : {u // u ≠ v} → V) Subtype.val).det := by
  sorry

/-- **Cayley's formula.** For `n ≥ 1` there are `n ^ (n - 2)` trees on `Fin n`. -/
theorem cayley (n : ℕ) (hn : 1 ≤ n) :
    Nat.card {T : SimpleGraph (Fin n) // T.IsTree} = n ^ (n - 2) := by
  sorry

end KirchhoffCayley
