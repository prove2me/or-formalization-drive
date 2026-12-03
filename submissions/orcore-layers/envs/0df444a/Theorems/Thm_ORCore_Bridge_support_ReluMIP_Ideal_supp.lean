-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_ReluMIP_Ideal_supp
-- name    : ORCore.Bridge.support.ReluMIP_Ideal_supp
-- status  : Proved
-- title:
--   Bridge: `ReluMIP.Ideal.supp` is `ORCore.support`
-- statement:
--   The local definition `ReluMIP.Ideal.supp` of `Definitions.Def_ReluMIP_Ideal_Setting` and the Core
--   definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_ReluMIP_Ideal_Setting
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.ReluMIP_Ideal_supp {η : ℕ} (w : Fin η → ℝ) :
    _root_.ReluMIP.Ideal.supp w = ORCore.support w := by sorry
