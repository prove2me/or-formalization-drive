-- Prove2me | solution 1 for ORCore.Bridge.hessian.ProxNewton_Exact_hessian

import Mathlib
import Definitions.Def_ProxNewton_Exact_Basic
import Definitions.Def_ORCore_L0_hessian

open scoped RealInnerProductSpace

theorem solution {n : ℕ} (g : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.ProxNewton.Exact.hessian g x = ORCore.hessian g x :=
  rfl
