-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.AdaptiveStepIPM_WideNbhd_norm2

import Mathlib
import Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {n : ℕ} (z : Fin n → ℝ) :
    _root_.AdaptiveStepIPM.WideNbhd.norm2 z = ORCore.l2Norm z :=
  rfl
