-- Prove2me | solution 1 for ORCore.Bridge.boolSign.WassFSG_Lip_signVal

import Mathlib
import Definitions.Def_WassFSG_Lip_Rademacher
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem solution (b : Bool) :
    _root_.WassFSG.Lip.signVal b = ORCore.boolSign b :=
  rfl
