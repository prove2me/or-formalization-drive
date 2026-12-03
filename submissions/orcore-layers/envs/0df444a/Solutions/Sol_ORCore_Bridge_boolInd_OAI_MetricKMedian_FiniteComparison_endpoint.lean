-- Prove2me | solution 1 for ORCore.Bridge.boolInd.OAI_MetricKMedian_FiniteComparison_endpoint

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_boolInd

theorem solution (s : Bool) :
    _root_.OAI.MetricKMedian.FiniteComparison.endpoint s = ORCore.boolInd s :=
  rfl
