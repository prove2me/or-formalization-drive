-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.VanderbeiLP_PathFollowing_norm1

import Mathlib
import Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem solution {k : ℕ} (v : Fin k → ℝ) :
    _root_.VanderbeiLP.PathFollowing.norm1 v = ORCore.l1Norm v :=
  rfl
