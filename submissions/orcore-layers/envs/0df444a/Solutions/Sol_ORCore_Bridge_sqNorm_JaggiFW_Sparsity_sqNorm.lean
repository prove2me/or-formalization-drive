-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.JaggiFW_Sparsity_sqNorm

import Mathlib
import Definitions.Def_JaggiFW_Sparsity_Setting
import Definitions.Def_ORCore_L0_sqNorm

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.JaggiFW.Sparsity.sqNorm x = ORCore.sqNorm x :=
  rfl
