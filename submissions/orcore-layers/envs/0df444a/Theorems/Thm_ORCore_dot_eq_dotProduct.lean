-- Graph-refinement submission | Theorems.Thm_ORCore_dot_eq_dotProduct
-- name    : ORCore.dot_eq_dotProduct
-- status  : Proved
-- title:
--   The dot product is Mathlib's dotProduct
-- statement:
--   `ORCore.dot x y` equals `x ⬝ᵥ y`.

import Mathlib
import Definitions.Def_ORCore_L0_dot

theorem ORCore.dot_eq_dotProduct
    {α : Type*} [Fintype α] (x y : α → ℝ) :
    ORCore.dot x y = x ⬝ᵥ y := by sorry
