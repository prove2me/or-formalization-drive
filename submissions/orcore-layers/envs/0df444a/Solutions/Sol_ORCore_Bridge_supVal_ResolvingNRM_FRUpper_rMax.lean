-- Prove2me | solution 1 for ORCore.Bridge.supVal.ResolvingNRM_FRUpper_rMax

import Mathlib
import Definitions.Def_ResolvingNRM_FRUpper_Model
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem solution {n : ℕ} (r : Fin n → ℝ) :
    _root_.ResolvingNRM.FRUpper.rMax r = ORCore.supVal r :=
  rfl
