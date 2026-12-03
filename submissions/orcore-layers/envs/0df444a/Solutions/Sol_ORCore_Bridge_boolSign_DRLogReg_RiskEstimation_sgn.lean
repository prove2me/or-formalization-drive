-- Prove2me | solution 1 for ORCore.Bridge.boolSign.DRLogReg_RiskEstimation_sgn

import Mathlib
import Definitions.Def_DRLogReg_RiskEstimation_Core
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory
open scoped ENNReal

theorem solution (y : Bool) :
    _root_.DRLogReg.RiskEstimation.sgn y = ORCore.boolSign y :=
  rfl
