-- Prove2me | solution 1 for ORCore.Bridge.supVal.SecretaryWD_DiscUpper_dmax

import Mathlib
import Definitions.Def_SecretaryWD_DiscUpper_DiscountedModel
import Definitions.Def_ORCore_L0_supVal

theorem solution {n : ℕ} (d : Fin n → ℝ) :
    _root_.SecretaryWD.DiscUpper.dmax d = ORCore.supVal d :=
  rfl
