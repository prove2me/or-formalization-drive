-- Prove2me | solution 1 for ORCore.Bridge.infVal.YeIPA_Center_vmin

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.Center.vmin v = ORCore.infVal v :=
  rfl
