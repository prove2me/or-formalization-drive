-- Prove2me | solution 1 for ORCore.Bridge.finBelow.NonRandomChoice_Assort_roSet

import Mathlib
import Definitions.Def_NonRandomChoice_Assort_Model
import Definitions.Def_ORCore_L0_finBelow

theorem solution (N n : ℕ) :
    _root_.NonRandomChoice.Assort.roSet N n = ORCore.finBelow N n :=
  rfl
