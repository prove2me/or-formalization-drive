-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.DoubleGreedyUSM_Fractional_indicator

import Mathlib
import Definitions.Def_DoubleGreedyUSM_Fractional_Algorithm4
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {X : Type} [DecidableEq X] (O : Finset X) :
    _root_.DoubleGreedyUSM.Fractional.indicator O = ORCore.indicatorVec O :=
  rfl
