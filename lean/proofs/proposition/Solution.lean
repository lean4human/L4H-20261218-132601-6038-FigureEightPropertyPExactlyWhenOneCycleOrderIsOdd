-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Combinatorics.Graph.Cactus.RaickwadeFigureEight

private theorem raickwadeAdjugateDiagonal {V : Type*} [Fintype V] [DecidableEq V]
    (A : Matrix V V ℝ) (i : V) :
    A.adjugate i i =
      (A.submatrix (Subtype.val : { j // j ≠ i } → V) Subtype.val).det := by
  let B := A.updateRow i (Pi.single i 1)
  letI : Fintype {j : V // j = i} := Subtype.fintype (fun j : V => j = i)
  have hRow : ∀ j, j = i → ∀ k, k ≠ i → B j k = 0 := by
    intro j hj k hk
    subst j
    simp only [B, Matrix.updateRow_self, Pi.single_eq_of_ne hk]
  have hSingle : (B.toSquareBlockProp fun j => j = i).det = 1 := by
    letI : Subsingleton { j : V // j = i } :=
      ⟨fun j k => Subtype.ext (j.property.trans k.property.symm)⟩
    rw [Matrix.det_eq_elem_of_subsingleton _ (⟨i, rfl⟩ : { j : V // j = i })]
    change B i i = 1
    simp only [B, Matrix.updateRow_self, Pi.single_eq_same]
  have hRemaining :
      B.toSquareBlockProp (fun j => j ≠ i) =
        A.submatrix (Subtype.val : { j // j ≠ i } → V) Subtype.val := by
    ext j k
    change B (j : V) (k : V) = A (j : V) (k : V)
    exact congrFun (Matrix.updateRow_ne (M := A) (b := Pi.single i 1) j.property) (k : V)
  calc
    A.adjugate i i = B.det := Matrix.adjugate_apply A i i
    _ = (B.toSquareBlockProp (fun j => j = i)).det *
        (B.toSquareBlockProp (fun j => j ≠ i)).det :=
      Matrix.twoBlockTriangular_det' B (fun j => j = i) hRow
    _ = _ := by rw [hSingle, hRemaining, one_mul]

private theorem raickwadeInverseDiagonal_iff {V : Type*} [Fintype V] [DecidableEq V]
    (A : Matrix V V ℝ) (hDet : A.det ≠ 0) (i : V) :
    (A⁻¹) i i = 0 ↔
      (A.submatrix (Subtype.val : { j // j ≠ i } → V) Subtype.val).det = 0 := by
  rw [Matrix.inv_def, Matrix.smul_apply, smul_eq_mul, Ring.inverse_eq_inv,
    raickwadeAdjugateDiagonal, mul_eq_zero]
  exact or_iff_right (inv_ne_zero hDet)

private theorem raickwadeFigureEightAdj_eq (p q : ℕ) (i j : RaickwadeFigureEightVertex p q) :
    raickwadeFigureEightAdj p q i j = (Raickwade.figureEight p q).Adj i j := by
  rcases i with (i | (i | i)) <;> rcases j with (j | (j | j)) <;> rfl

private theorem raickwadeFigureEightPropertyP_iff (p q : ℕ) :
    raickwadeFigureEightHasPropertyP p q ↔ Raickwade.HasPropertyP (Raickwade.figureEight p q) := by
  unfold raickwadeFigureEightHasPropertyP Raickwade.HasPropertyP
  refine exists_congr fun A => ?_
  change _ ↔
    A.IsSymm ∧
      (∀ i j, i ≠ j → (A i j ≠ 0 ↔ (Raickwade.figureEight p q).Adj i j)) ∧
      A.det ≠ 0 ∧ ∀ i, (A⁻¹) i i = 0
  simp_rw [raickwadeFigureEightAdj_eq]
  constructor
  · rintro ⟨hSymm, hSupport, hDet, hMinors⟩
    exact ⟨hSymm, hSupport, hDet, fun i => (raickwadeInverseDiagonal_iff A hDet i).mpr (hMinors i)⟩
  · rintro ⟨hSymm, hSupport, hDet, hDiagonal⟩
    exact ⟨hSymm, hSupport, hDet,
      fun i => (raickwadeInverseDiagonal_iff A hDet i).mp (hDiagonal i)⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro p q hp hq
  exact (raickwadeFigureEightPropertyP_iff p q).trans
    (Raickwade.figureEight_hasPropertyP_iff p q hp hq)
