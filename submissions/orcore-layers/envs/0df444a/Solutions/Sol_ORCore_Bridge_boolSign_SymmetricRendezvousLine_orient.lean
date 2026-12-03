-- Prove2me | solution 1 for ORCore.Bridge.boolSign.SymmetricRendezvousLine_orient

import Mathlib
import Definitions.Def_SymmetricRendezvousLine_defs
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem solution (b : Bool) :
    _root_.SymmetricRendezvousLine.orient b = ORCore.boolSign b :=
  rfl
