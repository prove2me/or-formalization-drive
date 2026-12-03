-- Prove2me | solution 1 for ORCore.Bridge.supNorm.YeIPA_Center_normInf

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.Center.normInf v = ORCore.supNorm v :=
  rfl
