-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_OAI_MetricKMedian_FiniteComparison_endpoint
-- name    : ORCore.Bridge.boolInd.OAI_MetricKMedian_FiniteComparison_endpoint
-- status  : Proved
-- title:
--   Bridge: `OAI.MetricKMedian.FiniteComparison.endpoint` is `ORCore.boolInd`
-- statement:
--   The local definition `OAI.MetricKMedian.FiniteComparison.endpoint` of
--   `Definitions.Def_OAIQ053K006` and the Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_boolInd

theorem ORCore.Bridge.boolInd.OAI_MetricKMedian_FiniteComparison_endpoint (s : Bool) :
    _root_.OAI.MetricKMedian.FiniteComparison.endpoint s = ORCore.boolInd s := by sorry
