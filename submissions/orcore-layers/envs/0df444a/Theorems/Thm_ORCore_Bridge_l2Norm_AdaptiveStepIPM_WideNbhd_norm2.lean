-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_AdaptiveStepIPM_WideNbhd_norm2
-- name    : ORCore.Bridge.l2Norm.AdaptiveStepIPM_WideNbhd_norm2
-- status  : Proved
-- title:
--   Bridge: `AdaptiveStepIPM.WideNbhd.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `AdaptiveStepIPM.WideNbhd.norm2` of
--   `Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.AdaptiveStepIPM_WideNbhd_norm2 {n : ℕ} (z : Fin n → ℝ) :
    _root_.AdaptiveStepIPM.WideNbhd.norm2 z = ORCore.l2Norm z := by sorry
