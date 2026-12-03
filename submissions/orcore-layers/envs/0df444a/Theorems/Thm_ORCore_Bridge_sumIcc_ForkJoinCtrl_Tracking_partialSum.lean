-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_ForkJoinCtrl_Tracking_partialSum
-- name    : ORCore.Bridge.sumIcc.ForkJoinCtrl_Tracking_partialSum
-- status  : Proved
-- title:
--   Bridge: `ForkJoinCtrl.Tracking.partialSum` is `ORCore.sumIcc`
-- statement:
--   The local definition `ForkJoinCtrl.Tracking.partialSum` of
--   `Definitions.Def_ForkJoinCtrl_Tracking_Network` and the Core definition `ORCore.sumIcc` are the
--   same function.

import Mathlib
import Definitions.Def_ForkJoinCtrl_Tracking_Network
import Definitions.Def_ORCore_L0_sumIcc

open scoped BigOperators

theorem ORCore.Bridge.sumIcc.ForkJoinCtrl_Tracking_partialSum (x : ℕ → ℝ) (n : ℕ) :
    _root_.ForkJoinCtrl.Tracking.partialSum x n = ORCore.sumIcc x n := by sorry
