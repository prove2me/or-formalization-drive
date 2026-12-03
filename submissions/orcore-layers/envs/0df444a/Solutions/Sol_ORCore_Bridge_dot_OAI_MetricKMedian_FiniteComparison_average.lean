-- Prove2me | solution 1 for ORCore.Bridge.dot.OAI_MetricKMedian_FiniteComparison_average

import Mathlib
import Definitions.Def_OAIQ053K006
import Definitions.Def_ORCore_L0_dot

theorem solution {I : Type*} [Fintype I] (π f : I → ℝ) :
    _root_.OAI.MetricKMedian.FiniteComparison.average π f = ORCore.dot π f :=
  rfl
