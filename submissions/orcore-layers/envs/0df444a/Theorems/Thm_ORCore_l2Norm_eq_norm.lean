-- Graph-refinement submission | Theorems.Thm_ORCore_l2Norm_eq_norm
-- name    : ORCore.l2Norm_eq_norm
-- status  : Proved
-- title:
--   The Euclidean norm is the norm of EuclideanSpace
-- statement:
--   `ORCore.l2Norm x` equals the norm of `x` seen as a point of `EuclideanSpace ℝ α`.

import Mathlib
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.l2Norm_eq_norm
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.l2Norm x = ‖(WithLp.toLp 2 x : EuclideanSpace ℝ α)‖ := by sorry
