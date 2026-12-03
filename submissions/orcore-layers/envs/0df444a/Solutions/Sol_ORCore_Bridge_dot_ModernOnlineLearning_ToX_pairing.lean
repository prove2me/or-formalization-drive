-- Prove2me | solution 1 for ORCore.Bridge.dot.ModernOnlineLearning_ToX_pairing

import Mathlib
import Definitions.Def_ModernOnlineLearning_ToX_Rademacher
import Definitions.Def_ORCore_L0_dot

theorem solution {d : ℕ} (x z : Fin d → ℝ) :
    _root_.ModernOnlineLearning.ToX.pairing x z = ORCore.dot x z :=
  rfl
