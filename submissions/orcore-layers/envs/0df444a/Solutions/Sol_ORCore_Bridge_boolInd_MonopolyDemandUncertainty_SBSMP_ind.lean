-- Prove2me | solution 1 for ORCore.Bridge.boolInd.MonopolyDemandUncertainty_SBSMP_ind

import Mathlib
import Definitions.Def_MonopolyDemandUncertainty_SBSMP_Setting
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory Set

theorem solution (b : Bool) :
    _root_.MonopolyDemandUncertainty.SBSMP.ind b = ORCore.boolInd b :=
  rfl
