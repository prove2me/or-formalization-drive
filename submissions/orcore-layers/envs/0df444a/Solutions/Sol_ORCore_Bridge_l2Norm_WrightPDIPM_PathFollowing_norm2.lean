-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.WrightPDIPM_PathFollowing_norm2

import Mathlib
import Definitions.Def_WrightPDIPM_PathFollowing_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.WrightPDIPM.PathFollowing.norm2 v = ORCore.l2Norm v :=
  rfl
