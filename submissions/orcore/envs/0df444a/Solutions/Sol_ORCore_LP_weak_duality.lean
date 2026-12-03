-- Prove2me | solution 1 for ORCore.LP.weak_duality

import Mathlib
import Definitions.Def_ORCore_LP_StandardForm

open Matrix

theorem solution
    {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (x : Fin n → ℝ) (y : Fin m → ℝ) (hx : ORCore.LP.PrimalFeasible A b x)
    (hy : ORCore.LP.DualFeasible A c y) : b ⬝ᵥ y ≤ c ⬝ᵥ x := by
  obtain ⟨hAx, hx0⟩ := hx
  have h1 : b ⬝ᵥ y = (Aᵀ *ᵥ y) ⬝ᵥ x := by
    rw [← hAx, Matrix.mulVec_transpose, dotProduct_comm (A *ᵥ x) y, Matrix.dotProduct_mulVec]
  rw [h1]
  exact dotProduct_le_dotProduct_of_nonneg_right hy hx0
