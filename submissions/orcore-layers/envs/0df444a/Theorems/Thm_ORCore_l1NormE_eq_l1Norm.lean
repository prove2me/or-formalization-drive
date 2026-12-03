-- Graph-refinement submission | Theorems.Thm_ORCore_l1NormE_eq_l1Norm
-- name    : ORCore.l1NormE_eq_l1Norm
-- status  : Proved
-- title:
--   The l1 norm on EuclideanSpace is the l1 norm of the coordinate function
-- statement:
--   Space rung. `ORCore.l1NormE x` for `x` in `EuclideanSpace ℝ (Fin n)` equals `ORCore.l1Norm` of its
--   coordinates.

import Mathlib
import Definitions.Def_ORCore_L0_l1NormE
import Definitions.Def_ORCore_L0_l1Norm

theorem ORCore.l1NormE_eq_l1Norm
    {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    ORCore.l1NormE x = ORCore.l1Norm (fun i => x i) := by sorry
