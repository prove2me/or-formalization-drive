-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.ModernConvex_EllipsoidMethod_eucNorm

import Mathlib
import Definitions.Def_ModernConvex_EllipsoidMethod_EllipsoidMethod
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.ModernConvex.EllipsoidMethod.eucNorm x = ORCore.l2NormDot x :=
  rfl
