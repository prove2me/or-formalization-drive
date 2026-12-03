-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.YeIPA_LP_norm2

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.norm2 v = ORCore.l2Norm v :=
  rfl
