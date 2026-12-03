-- Prove2me | solution 1 for ORCore.Bridge.supNorm.VanderbeiLP_PathFollowing_normInf

import Mathlib
import Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {k : ℕ} (v : Fin k → ℝ) :
    _root_.VanderbeiLP.PathFollowing.normInf v = ORCore.supNorm v :=
  rfl
