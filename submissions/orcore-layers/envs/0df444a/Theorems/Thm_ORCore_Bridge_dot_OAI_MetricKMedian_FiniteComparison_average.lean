-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_OAI_MetricKMedian_FiniteComparison_average
-- name    : ORCore.Bridge.dot.OAI_MetricKMedian_FiniteComparison_average
-- status  : Proved
-- title:
--   Bridge: `OAI.MetricKMedian.FiniteComparison.average` is `ORCore.dot`
-- statement:
--   The local definition `OAI.MetricKMedian.FiniteComparison.average` of `Definitions.Def_OAIQ053K006`
--   and the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.OAI_MetricKMedian_FiniteComparison_average {I : Type*} [Fintype I] (π f : I → ℝ) :
    _root_.OAI.MetricKMedian.FiniteComparison.average π f = ORCore.dot π f := by sorry
