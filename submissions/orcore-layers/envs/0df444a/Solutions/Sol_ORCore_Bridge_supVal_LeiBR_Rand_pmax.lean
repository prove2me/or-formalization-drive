-- Prove2me | solution 1 for ORCore.Bridge.supVal.LeiBR_Rand_pmax

import Mathlib
import Definitions.Def_LeiBR_Rand_Constants
import Definitions.Def_ORCore_L0_supVal

theorem solution {N : ℕ} (p : Fin N → ℝ) :
    _root_.LeiBR.Rand.pmax p = ORCore.supVal p :=
  rfl
