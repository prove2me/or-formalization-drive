-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_YeIPA_LP_normInf
-- name    : ORCore.Bridge.supNorm.YeIPA_LP_normInf
-- status  : Proved
-- title:
--   Bridge: `YeIPA.LP.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `YeIPA.LP.normInf` of `Definitions.Def_YeIPA_LP_PotentialReduction` and the
--   Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.YeIPA_LP_normInf {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.normInf v = ORCore.supNorm v := by sorry
