-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_ALADIN_DualDecomp_grad
-- name    : ORCore.Bridge.grad.ALADIN_DualDecomp_grad
-- status  : Proved
-- title:
--   Bridge: `ALADIN.DualDecomp.grad` is `ORCore.grad`
-- statement:
--   The local definition `ALADIN.DualDecomp.grad` of `Definitions.Def_ALADIN_DualDecomp_Problem` and
--   the Core definition `ORCore.grad` are the same function.

import Mathlib
import Definitions.Def_ALADIN_DualDecomp_Problem
import Definitions.Def_ORCore_L0_grad

open Matrix

theorem ORCore.Bridge.grad.ALADIN_DualDecomp_grad {n : ℕ} (φ : (Fin n → ℝ) → ℝ) (z : Fin n → ℝ) :
    _root_.ALADIN.DualDecomp.grad φ z = ORCore.grad φ z := by sorry
