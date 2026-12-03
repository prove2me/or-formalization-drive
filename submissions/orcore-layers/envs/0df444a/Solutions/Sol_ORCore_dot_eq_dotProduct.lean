-- Prove2me | solution 1 for ORCore.dot_eq_dotProduct

import Mathlib
import Definitions.Def_ORCore_L0_dot

theorem solution
    {α : Type*} [Fintype α] (x y : α → ℝ) :
    ORCore.dot x y = x ⬝ᵥ y :=
  rfl
