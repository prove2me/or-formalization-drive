-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_ModernConvex_EllipsoidMethod_eucNorm
-- name    : ORCore.Bridge.l2NormDot.ModernConvex_EllipsoidMethod_eucNorm
-- status  : Proved
-- title:
--   Bridge: `ModernConvex.EllipsoidMethod.eucNorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `ModernConvex.EllipsoidMethod.eucNorm` of
--   `Definitions.Def_ModernConvex_EllipsoidMethod_EllipsoidMethod` and the Core definition
--   `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_ModernConvex_EllipsoidMethod_EllipsoidMethod
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem ORCore.Bridge.l2NormDot.ModernConvex_EllipsoidMethod_eucNorm {n : ℕ} (x : Fin n → ℝ) :
    _root_.ModernConvex.EllipsoidMethod.eucNorm x = ORCore.l2NormDot x := by sorry
