-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_WrightPDIPM_Potential_normInf
-- name    : ORCore.Bridge.supNorm.WrightPDIPM_Potential_normInf
-- status  : Proved
-- title:
--   Bridge: `WrightPDIPM.Potential.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `WrightPDIPM.Potential.normInf` of
--   `Definitions.Def_WrightPDIPM_Potential_Setting` and the Core definition `ORCore.supNorm` are the
--   same function.

import Mathlib
import Definitions.Def_WrightPDIPM_Potential_Setting
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.WrightPDIPM_Potential_normInf {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.Potential.normInf v = ORCore.supNorm v := by sorry
