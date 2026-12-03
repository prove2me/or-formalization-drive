-- Prove2me | solution 1 for ORCore.Bridge.hessian.SelfScaledIPM_ShortStep_hess

import Mathlib
import Definitions.Def_SelfScaledIPM_ShortStep_Setting
import Definitions.Def_ORCore_L0_hessian

open scoped InnerProductSpace
open Filter Topology

theorem solution {n : ℕ} (F : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    _root_.SelfScaledIPM.ShortStep.hess F x = ORCore.hessian F x :=
  rfl
