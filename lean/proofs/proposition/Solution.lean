-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.RealRootedPermutations.Result

theorem wishpool_solution : wishpool_target_prop := by
  intro n π
  have hFullDegree :
      (∃ r : Fin (n + 1) → ℝ,
        (∀ i, 0 < r i) ∧ ballGalvinHyryWeingartnerWeaklySortsCoefficients π r) ↔
        ballGalvinHyryWeingartnerIsUnimodal π :=
    D5.S3.Combinatorics.RealRootedPermutations.Result.result n π
  refine ⟨?_, hFullDegree⟩
  intro hUnimodal
  obtain ⟨r, hPositive, hSorted⟩ := hFullDegree.mpr hUnimodal
  exact ⟨r, fun i => le_of_lt (hPositive i), hSorted⟩
