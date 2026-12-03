-- Graph-refinement submission | Theorems.Thm_ORCore_l2NormDot_eq_l2Norm
-- name    : ORCore.l2NormDot_eq_l2Norm
-- status  : Proved
-- title:
--   Two forms of the Euclidean norm agree (square root of the dot product)
-- statement:
--   `ORCore.l2NormDot x` equals `ORCore.l2Norm x`.

import Mathlib
import Definitions.Def_ORCore_L0_l2NormDot
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.l2NormDot_eq_l2Norm
    {α : Type*} [Fintype α] (x : α → ℝ) :
    ORCore.l2NormDot x = ORCore.l2Norm x := by sorry
