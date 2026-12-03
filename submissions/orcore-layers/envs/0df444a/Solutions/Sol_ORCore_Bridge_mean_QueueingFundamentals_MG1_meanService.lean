-- Prove2me | solution 1 for ORCore.Bridge.mean.QueueingFundamentals_MG1_meanService

import Mathlib
import Definitions.Def_QueueingFundamentals_MG1_embeddedChain
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem solution (B : Measure ℝ) :
    _root_.QueueingFundamentals.MG1.meanService B = ORCore.mean B :=
  rfl
