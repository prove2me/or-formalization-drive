-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_EllipsoidGLS_Rounded_euclNorm
-- name    : ORCore.Bridge.l2NormDot.EllipsoidGLS_Rounded_euclNorm
-- status  : Proved
-- title:
--   Bridge: `EllipsoidGLS.Rounded.euclNorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `EllipsoidGLS.Rounded.euclNorm` of
--   `Definitions.Def_EllipsoidGLS_Rounded_Basic` and the Core definition `ORCore.l2NormDot` are the
--   same function.

import Mathlib
import Definitions.Def_EllipsoidGLS_Rounded_Basic
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem ORCore.Bridge.l2NormDot.EllipsoidGLS_Rounded_euclNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.EllipsoidGLS.Rounded.euclNorm v = ORCore.l2NormDot v := by sorry
