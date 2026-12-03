-- Prove2me | solution 1 for ORCore.Bridge.supNorm.AdaptiveStepIPM_WideNbhd_normInf

import Mathlib
import Definitions.Def_AdaptiveStepIPM_WideNbhd_Neighborhoods
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {n : ℕ} (z : Fin n → ℝ) :
    _root_.AdaptiveStepIPM.WideNbhd.normInf z = ORCore.supNorm z :=
  rfl
