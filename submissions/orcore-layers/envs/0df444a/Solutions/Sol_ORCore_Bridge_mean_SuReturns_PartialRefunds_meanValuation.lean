-- Prove2me | solution 1 for ORCore.Bridge.mean.SuReturns_PartialRefunds_meanValuation

import Mathlib
import Definitions.Def_SuReturns_PartialRefunds_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem solution (ν : Measure ℝ) :
    _root_.SuReturns.PartialRefunds.meanValuation ν = ORCore.mean ν :=
  rfl
