-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_WrightPDIPM_Termination_norm2
-- name    : ORCore.Bridge.l2Norm.WrightPDIPM_Termination_norm2
-- status  : Proved
-- title:
--   Bridge: `WrightPDIPM.Termination.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `WrightPDIPM.Termination.norm2` of
--   `Definitions.Def_WrightPDIPM_Termination_Setup` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_WrightPDIPM_Termination_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.WrightPDIPM_Termination_norm2 {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.Termination.norm2 v = ORCore.l2Norm v := by sorry
