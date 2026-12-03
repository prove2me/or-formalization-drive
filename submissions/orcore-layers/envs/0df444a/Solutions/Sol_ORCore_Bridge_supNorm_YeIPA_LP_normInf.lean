-- Prove2me | solution 1 for ORCore.Bridge.supNorm.YeIPA_LP_normInf

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.normInf v = ORCore.supNorm v :=
  rfl
