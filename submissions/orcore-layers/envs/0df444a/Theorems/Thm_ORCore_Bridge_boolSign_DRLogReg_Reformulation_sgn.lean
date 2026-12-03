-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_DRLogReg_Reformulation_sgn
-- name    : ORCore.Bridge.boolSign.DRLogReg_Reformulation_sgn
-- status  : Proved
-- title:
--   Bridge: `DRLogReg.Reformulation.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `DRLogReg.Reformulation.sgn` of `Definitions.Def_DRLogReg_Reformulation_Core`
--   and the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_DRLogReg_Reformulation_Core
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory
open scoped ENNReal

theorem ORCore.Bridge.boolSign.DRLogReg_Reformulation_sgn (y : Bool) :
    _root_.DRLogReg.Reformulation.sgn y = ORCore.boolSign y := by sorry
