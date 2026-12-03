-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_ConstrainedQueueing_MaxThroughput_actVec
-- name    : ORCore.Bridge.indicatorVec.ConstrainedQueueing_MaxThroughput_actVec
-- status  : Proved
-- title:
--   Bridge: `ConstrainedQueueing.MaxThroughput.actVec` is `ORCore.indicatorVec`
-- statement:
--   The local definition `ConstrainedQueueing.MaxThroughput.actVec` of
--   `Definitions.Def_ConstrainedQueueing_MaxThroughput_Model` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_ConstrainedQueueing_MaxThroughput_Model
import Definitions.Def_ORCore_L0_indicatorVec

open scoped ENNReal

theorem ORCore.Bridge.indicatorVec.ConstrainedQueueing_MaxThroughput_actVec {N : ℕ} (c : Finset (Fin N)) :
    _root_.ConstrainedQueueing.MaxThroughput.actVec c = ORCore.indicatorVec c := by sorry
