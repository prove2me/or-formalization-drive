-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.WrightPDIPM_Termination_norm2

import Mathlib
import Definitions.Def_WrightPDIPM_Termination_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.Termination.norm2 v = ORCore.l2Norm v :=
  rfl
