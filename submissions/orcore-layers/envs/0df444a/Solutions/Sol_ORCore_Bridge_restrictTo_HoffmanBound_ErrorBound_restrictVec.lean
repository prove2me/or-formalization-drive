-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.HoffmanBound_ErrorBound_restrictVec

import Mathlib
import Definitions.Def_HoffmanBound_ErrorBound_Model
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem solution {m : ℕ} (S : Finset (Fin m)) (y : Fin m → ℝ) :
    _root_.HoffmanBound.ErrorBound.restrictVec S y = ORCore.restrictTo S y :=
  rfl
