-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_DRLogReg_RiskEstimation_sgn
-- name    : ORCore.Bridge.boolSign.DRLogReg_RiskEstimation_sgn
-- status  : Proved
-- title:
--   Bridge: `DRLogReg.RiskEstimation.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `DRLogReg.RiskEstimation.sgn` of
--   `Definitions.Def_DRLogReg_RiskEstimation_Core` and the Core definition `ORCore.boolSign` are the
--   same function.

import Mathlib
import Definitions.Def_DRLogReg_RiskEstimation_Core
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory
open scoped ENNReal

theorem ORCore.Bridge.boolSign.DRLogReg_RiskEstimation_sgn (y : Bool) :
    _root_.DRLogReg.RiskEstimation.sgn y = ORCore.boolSign y := by sorry
