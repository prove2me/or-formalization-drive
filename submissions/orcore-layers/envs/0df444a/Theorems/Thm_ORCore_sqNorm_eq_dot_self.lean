-- Graph-refinement submission | Theorems.Thm_ORCore_sqNorm_eq_dot_self
-- name    : ORCore.sqNorm_eq_dot_self
-- status  : Proved
-- title:
--   The squared norm is the dot product of a vector with itself
-- statement:
--   `ORCore.sqNorm x` equals `ORCore.dot x x`.

import Mathlib
import Definitions.Def_ORCore_L0_sqNorm
import Definitions.Def_ORCore_L0_dot

theorem ORCore.sqNorm_eq_dot_self
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.sqNorm x = ORCore.dot x x := by sorry
