-- Prove2me | solution 1 for ORCore.Bridge.mean.DynReinsDiv_HJB_claimMean

import Mathlib
import Definitions.Def_DynReinsDiv_HJB_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem solution (μ : Measure ℝ) :
    _root_.DynReinsDiv.HJB.claimMean μ = ORCore.mean μ :=
  rfl
