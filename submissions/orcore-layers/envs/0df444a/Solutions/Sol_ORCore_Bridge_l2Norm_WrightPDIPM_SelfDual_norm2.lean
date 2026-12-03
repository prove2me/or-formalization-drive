-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.WrightPDIPM_SelfDual_norm2

import Mathlib
import Definitions.Def_WrightPDIPM_SelfDual_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {N : ℕ} (v : Fin N → ℝ) :
    _root_.WrightPDIPM.SelfDual.norm2 v = ORCore.l2Norm v :=
  rfl
