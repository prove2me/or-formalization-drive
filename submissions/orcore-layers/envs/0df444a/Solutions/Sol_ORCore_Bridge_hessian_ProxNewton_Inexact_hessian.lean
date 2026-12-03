-- Prove2me | solution 1 for ORCore.Bridge.hessian.ProxNewton_Inexact_hessian

import Mathlib
import Definitions.Def_ProxNewton_Inexact_CompositeStep
import Definitions.Def_ORCore_L0_hessian

open scoped RealInnerProductSpace

theorem solution {n : ℕ} (g : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.ProxNewton.Inexact.hessian g x = ORCore.hessian g x :=
  rfl
