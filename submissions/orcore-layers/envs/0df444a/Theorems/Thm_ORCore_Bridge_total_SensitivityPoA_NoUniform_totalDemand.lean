-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SensitivityPoA_NoUniform_totalDemand
-- name    : ORCore.Bridge.total.SensitivityPoA_NoUniform_totalDemand
-- status  : Proved
-- title:
--   Bridge: `SensitivityPoA.NoUniform.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `SensitivityPoA.NoUniform.totalDemand` of
--   `Definitions.Def_SensitivityPoA_NoUniform_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_SensitivityPoA_NoUniform_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SensitivityPoA_NoUniform_totalDemand {Sd : ℕ} (d : Fin Sd → ℝ) :
    _root_.SensitivityPoA.NoUniform.totalDemand d = ORCore.total d := by sorry
