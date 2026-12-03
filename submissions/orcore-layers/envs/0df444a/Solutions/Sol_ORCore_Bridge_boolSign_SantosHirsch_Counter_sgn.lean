-- Prove2me | solution 1 for ORCore.Bridge.boolSign.SantosHirsch_Counter_sgn

import Mathlib
import Definitions.Def_SantosHirsch_Counter_Setting
import Definitions.Def_ORCore_L0_boolSign

open scoped RealInnerProductSpace

theorem solution (s : Bool) :
    _root_.SantosHirsch.Counter.sgn s = ORCore.boolSign s :=
  rfl
