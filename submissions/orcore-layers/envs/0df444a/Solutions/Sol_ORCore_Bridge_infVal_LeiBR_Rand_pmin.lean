-- Prove2me | solution 1 for ORCore.Bridge.infVal.LeiBR_Rand_pmin

import Mathlib
import Definitions.Def_LeiBR_Rand_Constants
import Definitions.Def_ORCore_L0_infVal

theorem solution {N : ℕ} (p : Fin N → ℝ) :
    _root_.LeiBR.Rand.pmin p = ORCore.infVal p :=
  rfl
