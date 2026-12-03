-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.ForkJoinCtrl_Tracking_partialSum

import Mathlib
import Definitions.Def_ForkJoinCtrl_Tracking_Network
import Definitions.Def_ORCore_L0_sumIcc

open scoped BigOperators

theorem solution (x : ℕ → ℝ) (n : ℕ) :
    _root_.ForkJoinCtrl.Tracking.partialSum x n = ORCore.sumIcc x n :=
  rfl
