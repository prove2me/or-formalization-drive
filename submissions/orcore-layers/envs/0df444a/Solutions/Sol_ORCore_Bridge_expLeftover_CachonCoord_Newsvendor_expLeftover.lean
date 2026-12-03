-- Prove2me | solution 1 for ORCore.Bridge.expLeftover.CachonCoord_Newsvendor_expLeftover

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) (q : ℝ) :
    _root_.CachonCoord.Newsvendor.expLeftover D q = ORCore.expLeftover D q :=
  rfl
