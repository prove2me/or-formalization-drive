-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.YeIPA_WorstCase_norm2

import Mathlib
import Definitions.Def_YeIPA_WorstCase_RankOneUpdate
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.WorstCase.norm2 v = ORCore.l2Norm v :=
  rfl
