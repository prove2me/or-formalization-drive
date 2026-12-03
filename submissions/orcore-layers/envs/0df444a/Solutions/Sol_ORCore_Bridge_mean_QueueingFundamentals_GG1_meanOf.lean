-- Prove2me | solution 1 for ORCore.Bridge.mean.QueueingFundamentals_GG1_meanOf

import Mathlib
import Definitions.Def_QueueingFundamentals_GG1_Lindley
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem solution (A : Measure ℝ) :
    _root_.QueueingFundamentals.GG1.meanOf A = ORCore.mean A :=
  rfl
