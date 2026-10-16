/-
Copyright (c) 2026 Juan Pablo Traverso Gianini. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juan Pablo Traverso Gianini
-/
module

public import Mathlib
public import MatrixTreeLib.MatrixTree

/-!
# Proofs of the statements in `Challenge.lean`

The theorems are proved in `MatrixTreeLib/MatrixTree.lean` (namespace `MatrixTree`): the
Cauchy–Binet formula by expanding the determinant over all maps and grouping the injective ones
by image and permutation; the matrix-tree theorem by writing the Laplacian as the product of an
oriented incidence matrix with its transpose and applying Cauchy–Binet (a square minor of the
reduced incidence matrix is ±1 exactly when its edges form a spanning tree, and 0 otherwise); and
Cayley's formula by applying the matrix-tree theorem to the complete graph.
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
        (B.submatrix (S.1.orderEmbOfFin S.2) id).det :=
  MatrixTree.cauchy_binet A B

/-- **Kirchhoff's matrix-tree theorem.** The number of spanning trees of a finite graph is the
determinant of its Laplacian with the row and column of any vertex removed. -/
theorem matrix_tree {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (v : V) :
    (Nat.card {H : SimpleGraph V // H ≤ G ∧ H.IsTree} : ℤ) =
      ((G.lapMatrix ℤ).submatrix (Subtype.val : {u // u ≠ v} → V) Subtype.val).det :=
  MatrixTree.matrix_tree G v

/-- **Cayley's formula.** For `n ≥ 1` there are `n ^ (n - 2)` trees on `Fin n`. -/
theorem cayley (n : ℕ) (hn : 1 ≤ n) :
    Nat.card {T : SimpleGraph (Fin n) // T.IsTree} = n ^ (n - 2) :=
  MatrixTree.cayley n hn

end KirchhoffCayley
