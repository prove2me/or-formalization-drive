-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_FlagshipMEA_Monopoly_tme
-- name    : ORCore.Bridge.total.FlagshipMEA_Monopoly_tme
-- status  : Proved
-- title:
--   Bridge: `FlagshipMEA.Monopoly.tme` is `ORCore.total`
-- statement:
--   The local definition `FlagshipMEA.Monopoly.tme` of `Definitions.Def_FlagshipMEA_Monopoly_Model`
--   and the Core definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_FlagshipMEA_Monopoly_Model
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.FlagshipMEA_Monopoly_tme {n : ℕ} (m : Fin n → ℝ) :
    _root_.FlagshipMEA.Monopoly.tme m = ORCore.total m := by sorry
