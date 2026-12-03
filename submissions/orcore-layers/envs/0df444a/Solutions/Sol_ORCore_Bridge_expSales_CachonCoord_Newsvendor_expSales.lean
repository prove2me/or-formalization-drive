-- Prove2me | solution 1 for ORCore.Bridge.expSales.CachonCoord_Newsvendor_expSales

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_expSales

open MeasureTheory ProbabilityTheory

theorem solution (D : Measure ℝ) (q : ℝ) :
    _root_.CachonCoord.Newsvendor.expSales D q = ORCore.expSales D q :=
  rfl
