-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RobustUncLP_Ellipsoidal_euclidNorm

import Mathlib
import Definitions.Def_RobustUncLP_Ellipsoidal_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {M : ℕ} (v : Fin M → ℝ) :
    _root_.RobustUncLP.Ellipsoidal.euclidNorm v = ORCore.l2Norm v :=
  rfl
