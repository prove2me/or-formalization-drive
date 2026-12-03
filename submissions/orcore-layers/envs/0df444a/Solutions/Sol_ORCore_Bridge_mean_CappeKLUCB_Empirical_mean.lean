-- Prove2me | solution 1 for ORCore.Bridge.mean.CappeKLUCB_Empirical_mean

import Mathlib
import Definitions.Def_CappeKLUCB_Empirical_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem solution (ν : Measure ℝ) :
    _root_.CappeKLUCB.Empirical.mean ν = ORCore.mean ν :=
  rfl
