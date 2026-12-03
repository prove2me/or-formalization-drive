-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.HoffmanBound_ErrorBound_sumNorm

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_NormConstants
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem solution {k : ℕ} (x : Fin k → ℝ) :
    _root_.HoffmanBound.ErrorBound.sumNorm x = ORCore.l1Norm x :=
  rfl
