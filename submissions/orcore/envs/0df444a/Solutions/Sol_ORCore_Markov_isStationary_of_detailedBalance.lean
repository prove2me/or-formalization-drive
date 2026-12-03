-- Prove2me | solution 1 for ORCore.Markov.isStationary_of_detailedBalance

import Mathlib
import Definitions.Def_mm_basic

theorem solution
    {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ)
    (hπ : MarkovMixing.IsDist π) (hP : MarkovMixing.IsStochastic P)
    (h : MarkovMixing.DetailedBalance P π) : MarkovMixing.IsStationary P π := by
  refine ⟨hπ, ?_⟩
  funext y
  simp only [Matrix.vecMul, dotProduct]
  calc ∑ x, π x * P x y = ∑ x, π y * P y x := Finset.sum_congr rfl fun x _ => h x y
    _ = π y := by rw [← Finset.mul_sum, hP.2 y, mul_one]
