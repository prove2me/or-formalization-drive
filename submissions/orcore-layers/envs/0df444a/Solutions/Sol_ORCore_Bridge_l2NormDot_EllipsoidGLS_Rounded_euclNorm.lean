-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.EllipsoidGLS_Rounded_euclNorm

import Mathlib
import Definitions.Def_EllipsoidGLS_Rounded_Basic
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.EllipsoidGLS.Rounded.euclNorm v = ORCore.l2NormDot v :=
  rfl
