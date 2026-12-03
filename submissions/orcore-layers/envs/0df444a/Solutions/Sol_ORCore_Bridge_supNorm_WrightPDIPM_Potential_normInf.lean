-- Prove2me | solution 1 for ORCore.Bridge.supNorm.WrightPDIPM_Potential_normInf

import Mathlib
import Definitions.Def_WrightPDIPM_Potential_Setting
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.Potential.normInf v = ORCore.supNorm v :=
  rfl
