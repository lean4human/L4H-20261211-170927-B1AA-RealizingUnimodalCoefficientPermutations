import Mathlib

def ballGalvinHyryWeingartnerIsUnimodal {n : ℕ} (π : Equiv.Perm (Fin (n + 1))) : Prop :=
  (∀ i j : Fin (n + 1), i < j → j ≤ π (Fin.last n) → π.symm i < π.symm j) ∧
    (∀ i j : Fin (n + 1), π (Fin.last n) ≤ i → i < j → π.symm j < π.symm i)

def ballGalvinHyryWeingartnerWeaklySortsCoefficients {n : ℕ} (π : Equiv.Perm (Fin (n + 1)))
    (r : Fin (n + 1) → ℝ) : Prop :=
  Monotone (fun t : Fin (n + 1) =>
    (Finset.univ.prod (fun i : Fin (n + 1) =>
      1 + Polynomial.C (r i) * Polynomial.X)).coeff ((π t : ℕ) + 1))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (π : Equiv.Perm (Fin (n + 1))),
    (ballGalvinHyryWeingartnerIsUnimodal π →
      ∃ r : Fin (n + 1) → ℝ, (∀ i, 0 ≤ r i) ∧ ballGalvinHyryWeingartnerWeaklySortsCoefficients π r) ∧
    ((∃ r : Fin (n + 1) → ℝ,
      (∀ i, 0 < r i) ∧ ballGalvinHyryWeingartnerWeaklySortsCoefficients π r) ↔
      ballGalvinHyryWeingartnerIsUnimodal π)
