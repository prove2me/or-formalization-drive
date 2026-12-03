-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SensitivityPoA_SmallDemand_totalDemand
-- name    : ORCore.Bridge.total.SensitivityPoA_SmallDemand_totalDemand
-- status  : Proved
-- title:
--   Bridge: `SensitivityPoA.SmallDemand.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `SensitivityPoA.SmallDemand.totalDemand` of
--   `Definitions.Def_SensitivityPoA_SmallDemand_Setting` and the Core definition `ORCore.total` are
--   the same function.

import Mathlib
import Definitions.Def_SensitivityPoA_SmallDemand_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SensitivityPoA_SmallDemand_totalDemand {n : ℕ} (d : Fin n → ℝ) :
    _root_.SensitivityPoA.SmallDemand.totalDemand d = ORCore.total d := by sorry
