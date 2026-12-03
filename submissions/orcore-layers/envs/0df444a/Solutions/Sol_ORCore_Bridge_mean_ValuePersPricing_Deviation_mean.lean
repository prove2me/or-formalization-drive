-- Prove2me | solution 1 for ORCore.Bridge.mean.ValuePersPricing_Deviation_mean

import Mathlib
import Definitions.Def_ValuePersPricing_Deviation_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory Set

theorem solution (ν : Measure ℝ) :
    _root_.ValuePersPricing.Deviation.mean ν = ORCore.mean ν :=
  rfl
