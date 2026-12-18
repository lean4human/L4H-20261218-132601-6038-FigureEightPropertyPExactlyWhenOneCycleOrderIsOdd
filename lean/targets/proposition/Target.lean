import Mathlib

/-- The common vertex, followed by the two disjoint paths left after deleting it. -/
abbrev RaickwadeFigureEightVertex (p q : ℕ) :=
  Unit ⊕ (Fin (p - 1) ⊕ Fin (q - 1))

/-- Join the common vertex to both endpoints of each path. -/
def raickwadeFigureEightAdj (p q : ℕ) :
    RaickwadeFigureEightVertex p q → RaickwadeFigureEightVertex p q → Prop
  | .inl _, .inl _ => False
  | .inl _, .inr (.inl j) => j.val = 0 ∨ j.val + 1 = p - 1
  | .inr (.inl i), .inl _ => i.val = 0 ∨ i.val + 1 = p - 1
  | .inl _, .inr (.inr j) => j.val = 0 ∨ j.val + 1 = q - 1
  | .inr (.inr i), .inl _ => i.val = 0 ∨ i.val + 1 = q - 1
  | .inr (.inl i), .inr (.inl j) => (SimpleGraph.pathGraph (p - 1)).Adj i j
  | .inr (.inr i), .inr (.inr j) => (SimpleGraph.pathGraph (q - 1)).Adj i j
  | .inr (.inl _), .inr (.inr _) => False
  | .inr (.inr _), .inr (.inl _) => False

/-- Definition 1.1, using the submatrix formed by deleting each vertex in turn. -/
def raickwadeFigureEightHasPropertyP (p q : ℕ) : Prop :=
  ∃ A : Matrix (RaickwadeFigureEightVertex p q) (RaickwadeFigureEightVertex p q) ℝ,
    A.IsSymm ∧
    (∀ i j, i ≠ j → (A i j ≠ 0 ↔ raickwadeFigureEightAdj p q i j)) ∧
    A.det ≠ 0 ∧
    ∀ i, (A.submatrix (Subtype.val : { j // j ≠ i } → RaickwadeFigureEightVertex p q)
      Subtype.val).det = 0

/-- Raickwade's Problem 4.9, with the parity condition supplied by Trureturing. -/
def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, 3 ≤ p → 3 ≤ q →
    (raickwadeFigureEightHasPropertyP p q ↔ Odd p ∨ Odd q)
