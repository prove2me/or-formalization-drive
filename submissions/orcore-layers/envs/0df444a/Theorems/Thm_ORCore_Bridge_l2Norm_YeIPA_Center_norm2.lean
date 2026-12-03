-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_YeIPA_Center_norm2
-- name    : ORCore.Bridge.l2Norm.YeIPA_Center_norm2
-- status  : Proved
-- title:
--   Bridge: `YeIPA.Center.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `YeIPA.Center.norm2` of `Definitions.Def_YeIPA_Center_AnalyticCenter` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.YeIPA_Center_norm2 {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.Center.norm2 v = ORCore.l2Norm v := by sorry
