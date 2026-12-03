-- Prove2me | solution 1 for ORCore.Bridge.supNorm.HoffmanBound_ErrorBound_maxNorm

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_NormConstants
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {k : ℕ} (x : Fin k → ℝ) :
    _root_.HoffmanBound.ErrorBound.maxNorm x = ORCore.supNorm x :=
  rfl
