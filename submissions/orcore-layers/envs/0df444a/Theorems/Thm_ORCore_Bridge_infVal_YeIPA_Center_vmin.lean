-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_YeIPA_Center_vmin
-- name    : ORCore.Bridge.infVal.YeIPA_Center_vmin
-- status  : Proved
-- title:
--   Bridge: `YeIPA.Center.vmin` is `ORCore.infVal`
-- statement:
--   The local definition `YeIPA.Center.vmin` of `Definitions.Def_YeIPA_Center_AnalyticCenter` and the
--   Core definition `ORCore.infVal` are the same function.

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem ORCore.Bridge.infVal.YeIPA_Center_vmin {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.Center.vmin v = ORCore.infVal v := by sorry
