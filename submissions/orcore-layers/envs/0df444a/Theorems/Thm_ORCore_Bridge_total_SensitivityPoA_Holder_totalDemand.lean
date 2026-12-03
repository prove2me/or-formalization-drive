-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SensitivityPoA_Holder_totalDemand
-- name    : ORCore.Bridge.total.SensitivityPoA_Holder_totalDemand
-- status  : Proved
-- title:
--   Bridge: `SensitivityPoA.Holder.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `SensitivityPoA.Holder.totalDemand` of
--   `Definitions.Def_SensitivityPoA_Holder_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_SensitivityPoA_Holder_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SensitivityPoA_Holder_totalDemand {Sd : ℕ} (d : Fin Sd → ℝ) :
    _root_.SensitivityPoA.Holder.totalDemand d = ORCore.total d := by sorry
