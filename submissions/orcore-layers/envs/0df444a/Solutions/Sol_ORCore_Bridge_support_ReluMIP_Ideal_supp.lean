-- Prove2me | solution 1 for ORCore.Bridge.support.ReluMIP_Ideal_supp

import Mathlib
import Definitions.Def_ReluMIP_Ideal_Setting
import Definitions.Def_ORCore_L0_support

theorem solution {η : ℕ} (w : Fin η → ℝ) :
    _root_.ReluMIP.Ideal.supp w = ORCore.support w :=
  rfl
