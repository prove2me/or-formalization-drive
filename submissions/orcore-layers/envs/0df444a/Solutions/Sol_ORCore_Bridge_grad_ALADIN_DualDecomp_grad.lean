-- Prove2me | solution 1 for ORCore.Bridge.grad.ALADIN_DualDecomp_grad

import Mathlib
import Definitions.Def_ALADIN_DualDecomp_Problem
import Definitions.Def_ORCore_L0_grad

open Matrix

theorem solution {n : ℕ} (φ : (Fin n → ℝ) → ℝ) (z : Fin n → ℝ) :
    _root_.ALADIN.DualDecomp.grad φ z = ORCore.grad φ z :=
  rfl
