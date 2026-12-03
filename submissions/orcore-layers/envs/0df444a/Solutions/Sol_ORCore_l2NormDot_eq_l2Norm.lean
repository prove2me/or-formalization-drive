-- Prove2me | solution 1 for ORCore.l2NormDot_eq_l2Norm

import Mathlib
import Definitions.Def_ORCore_L0_l2NormDot
import Definitions.Def_ORCore_L0_l2Norm

theorem solution
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.l2NormDot x = ORCore.l2Norm x :=
  by
  simp [ORCore.l2NormDot, ORCore.l2Norm, dotProduct, pow_two]
