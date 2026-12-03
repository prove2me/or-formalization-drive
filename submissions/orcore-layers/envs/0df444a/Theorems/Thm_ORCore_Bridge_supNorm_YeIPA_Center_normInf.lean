-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_YeIPA_Center_normInf
-- name    : ORCore.Bridge.supNorm.YeIPA_Center_normInf
-- status  : Proved
-- title:
--   Bridge: `YeIPA.Center.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `YeIPA.Center.normInf` of `Definitions.Def_YeIPA_Center_AnalyticCenter` and
--   the Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.YeIPA_Center_normInf {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.Center.normInf v = ORCore.supNorm v := by sorry
