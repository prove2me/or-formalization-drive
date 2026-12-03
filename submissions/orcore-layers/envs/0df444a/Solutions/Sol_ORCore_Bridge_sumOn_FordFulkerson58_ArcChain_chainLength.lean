-- Prove2me | solution 1 for ORCore.Bridge.sumOn.FordFulkerson58_ArcChain_chainLength

import Mathlib
import Definitions.Def_FordFulkerson58_ArcChain_Labeling
import Definitions.Def_ORCore_L0_sumOn

theorem solution {E : Type*} (l : E → ℝ) (C : Finset E) :
    _root_.FordFulkerson58.ArcChain.chainLength l C = ORCore.sumOn l C :=
  rfl
