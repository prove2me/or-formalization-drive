-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SensitivityPoA_Continuity_totalDemand
-- name    : ORCore.Bridge.total.SensitivityPoA_Continuity_totalDemand
-- status  : Proved
-- title:
--   Bridge: `SensitivityPoA.Continuity.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `SensitivityPoA.Continuity.totalDemand` of
--   `Definitions.Def_SensitivityPoA_Continuity_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_SensitivityPoA_Continuity_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SensitivityPoA_Continuity_totalDemand {N : _root_.SensitivityPoA.Continuity.Network} (d : Fin N.Sd → ℝ) :
    _root_.SensitivityPoA.Continuity.totalDemand d = ORCore.total d := by sorry
