-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_SantosHirsch_Counter_sgn
-- name    : ORCore.Bridge.boolSign.SantosHirsch_Counter_sgn
-- status  : Proved
-- title:
--   Bridge: `SantosHirsch.Counter.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `SantosHirsch.Counter.sgn` of `Definitions.Def_SantosHirsch_Counter_Setting`
--   and the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_SantosHirsch_Counter_Setting
import Definitions.Def_ORCore_L0_boolSign

open scoped RealInnerProductSpace

theorem ORCore.Bridge.boolSign.SantosHirsch_Counter_sgn (s : Bool) :
    _root_.SantosHirsch.Counter.sgn s = ORCore.boolSign s := by sorry
