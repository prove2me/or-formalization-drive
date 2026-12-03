-- Prove2me | solution 1 for ORCore.Bridge.boolSign.SBMThreshold_Main_spin

import Mathlib
import Definitions.Def_SBMThreshold_Main_Setting
import Definitions.Def_ORCore_L0_boolSign

open Finset
open scoped Classical

theorem solution (x : Bool) :
    _root_.SBMThreshold.Main.spin x = ORCore.boolSign x :=
  rfl
