-- Prove2me | solution 1 for ORCore.Bridge.finBelow.HiringLP_SimUpper_valueOrdered

import Mathlib
import Definitions.Def_HiringLP_SimUpper_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem solution {n : ℕ} (m : ℕ) :
    _root_.HiringLP.SimUpper.valueOrdered m = ORCore.finBelow n m :=
  rfl
