-- Prove2me | solution 1 for ORCore.Bridge.supNorm.YeIPA_WorstCase_normInf

import Mathlib
import Definitions.Def_YeIPA_WorstCase_RankOneUpdate
import Definitions.Def_ORCore_L0_supNorm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.WorstCase.normInf v = ORCore.supNorm v :=
  rfl
