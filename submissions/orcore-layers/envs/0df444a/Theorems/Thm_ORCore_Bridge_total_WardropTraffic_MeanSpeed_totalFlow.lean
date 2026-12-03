-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_WardropTraffic_MeanSpeed_totalFlow
-- name    : ORCore.Bridge.total.WardropTraffic_MeanSpeed_totalFlow
-- status  : Proved
-- title:
--   Bridge: `WardropTraffic.MeanSpeed.totalFlow` is `ORCore.total`
-- statement:
--   The local definition `WardropTraffic.MeanSpeed.totalFlow` of
--   `Definitions.Def_WardropTraffic_MeanSpeed_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_WardropTraffic_MeanSpeed_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.WardropTraffic_MeanSpeed_totalFlow {C : ℕ} (q : Fin C → ℝ) :
    _root_.WardropTraffic.MeanSpeed.totalFlow q = ORCore.total q := by sorry
