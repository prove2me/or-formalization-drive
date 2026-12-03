-- Prove2me | solution 1 for ORCore.l2Norm_eq_norm

import Mathlib
import Definitions.Def_ORCore_L0_l2Norm

theorem solution
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.l2Norm x = ‖(WithLp.toLp 2 x : EuclideanSpace ℝ α)‖ :=
  by
  rw [EuclideanSpace.norm_eq]
  simp [ORCore.l2Norm, sq_abs]
