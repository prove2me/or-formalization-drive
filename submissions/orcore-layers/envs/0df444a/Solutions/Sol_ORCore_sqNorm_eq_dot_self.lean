-- Prove2me | solution 1 for ORCore.sqNorm_eq_dot_self

import Mathlib
import Definitions.Def_ORCore_L0_sqNorm
import Definitions.Def_ORCore_L0_dot

theorem solution
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.sqNorm x = ORCore.dot x x :=
  by
  simp [ORCore.sqNorm, ORCore.dot, pow_two]
