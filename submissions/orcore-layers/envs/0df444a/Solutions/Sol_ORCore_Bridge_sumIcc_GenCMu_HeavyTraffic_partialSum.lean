-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.GenCMu_HeavyTraffic_partialSum

import Mathlib
import Definitions.Def_GenCMu_HeavyTraffic_Model
import Definitions.Def_ORCore_L0_sumIcc

open Filter Topology Finset

theorem solution (u : ℕ → ℝ) (j : ℕ) :
    _root_.GenCMu.HeavyTraffic.partialSum u j = ORCore.sumIcc u j :=
  rfl
