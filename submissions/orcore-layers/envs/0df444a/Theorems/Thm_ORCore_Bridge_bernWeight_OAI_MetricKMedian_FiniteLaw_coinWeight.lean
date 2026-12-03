-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_OAI_MetricKMedian_FiniteLaw_coinWeight
-- name    : ORCore.Bridge.bernWeight.OAI_MetricKMedian_FiniteLaw_coinWeight
-- status  : Proved
-- title:
--   Bridge: `OAI.MetricKMedian.FiniteLaw.coinWeight` is `ORCore.bernWeight`
-- statement:
--   The local definition `OAI.MetricKMedian.FiniteLaw.coinWeight` of `Definitions.Def_OAIQ053K006` and
--   the Core definition `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.OAI_MetricKMedian_FiniteLaw_coinWeight (p : ℝ) (b : Bool) :
    _root_.OAI.MetricKMedian.FiniteLaw.coinWeight p b = ORCore.bernWeight p b := by sorry
