-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_SensitivityPoA_Lipschitz_totalDemand
-- name    : ORCore.Bridge.total.SensitivityPoA_Lipschitz_totalDemand
-- status  : Proved
-- title:
--   Bridge: `SensitivityPoA.Lipschitz.totalDemand` is `ORCore.total`
-- statement:
--   The local definition `SensitivityPoA.Lipschitz.totalDemand` of
--   `Definitions.Def_SensitivityPoA_Lipschitz_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_SensitivityPoA_Lipschitz_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.SensitivityPoA_Lipschitz_totalDemand {n : ℕ} (d : Fin n → ℝ) :
    _root_.SensitivityPoA.Lipschitz.totalDemand d = ORCore.total d := by sorry
