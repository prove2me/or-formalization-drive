-- Prove2me | solution 1 for ORCore.Bridge.infVal.YeIPA_LP_vmin

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.vmin v = ORCore.infVal v :=
  rfl
