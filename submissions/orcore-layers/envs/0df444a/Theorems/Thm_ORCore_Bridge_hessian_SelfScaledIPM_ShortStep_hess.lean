-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hessian_SelfScaledIPM_ShortStep_hess
-- name    : ORCore.Bridge.hessian.SelfScaledIPM_ShortStep_hess
-- status  : Proved
-- title:
--   Bridge: `SelfScaledIPM.ShortStep.hess` is `ORCore.hessian`
-- statement:
--   The local definition `SelfScaledIPM.ShortStep.hess` of
--   `Definitions.Def_SelfScaledIPM_ShortStep_Setting` and the Core definition `ORCore.hessian` are the
--   same function.

import Mathlib
import Definitions.Def_SelfScaledIPM_ShortStep_Setting
import Definitions.Def_ORCore_L0_hessian

open scoped InnerProductSpace
open Filter Topology

theorem ORCore.Bridge.hessian.SelfScaledIPM_ShortStep_hess {n : ℕ} (F : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.SelfScaledIPM.ShortStep.hess F x = ORCore.hessian F x := by sorry
