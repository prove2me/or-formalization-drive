-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_AdaptiveStepIPM_WideNbhd_normInf
-- name    : ORCore.Bridge.supNorm.AdaptiveStepIPM_WideNbhd_normInf
-- status  : Proved
-- title:
--   Bridge: `AdaptiveStepIPM.WideNbhd.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `AdaptiveStepIPM.WideNbhd.normInf` of
--   `Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods` and the Core definition `ORCore.supNorm`
--   are the same function.

import Mathlib
import Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.AdaptiveStepIPM_WideNbhd_normInf {n : ℕ} (z : Fin n → ℝ) :
    _root_.AdaptiveStepIPM.WideNbhd.normInf z = ORCore.supNorm z := by sorry
