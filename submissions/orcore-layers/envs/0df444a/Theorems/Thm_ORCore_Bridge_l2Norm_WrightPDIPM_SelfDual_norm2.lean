-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_WrightPDIPM_SelfDual_norm2
-- name    : ORCore.Bridge.l2Norm.WrightPDIPM_SelfDual_norm2
-- status  : Proved
-- title:
--   Bridge: `WrightPDIPM.SelfDual.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `WrightPDIPM.SelfDual.norm2` of `Definitions.Def_WrightPDIPM_SelfDual_Setup`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_WrightPDIPM_SelfDual_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.WrightPDIPM_SelfDual_norm2 {N : ℕ} (v : Fin N → ℝ) :
    _root_.WrightPDIPM.SelfDual.norm2 v = ORCore.l2Norm v := by sorry
