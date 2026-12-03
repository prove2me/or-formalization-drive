-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.OAI_MetricKMedian_FiniteLaw_coinWeight

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (p : ℝ) (b : Bool) :
    _root_.OAI.MetricKMedian.FiniteLaw.coinWeight p b = ORCore.bernWeight p b :=
  rfl
