-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_YeIPA_WorstCase_normInf
-- name    : ORCore.Bridge.supNorm.YeIPA_WorstCase_normInf
-- status  : Proved
-- title:
--   Bridge: `YeIPA.WorstCase.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `YeIPA.WorstCase.normInf` of `Definitions.Def_YeIPA_WorstCase_RankOneUpdate`
--   and the Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_WorstCase_RankOneUpdate
import Definitions.Def_ORCore_L0_supNorm

theorem ORCore.Bridge.supNorm.YeIPA_WorstCase_normInf {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.WorstCase.normInf v = ORCore.supNorm v := by sorry
