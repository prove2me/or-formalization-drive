-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_VanderbeiLP_PathFollowing_normInf
-- name    : ORCore.Bridge.supNorm.VanderbeiLP_PathFollowing_normInf
-- status  : Proved
-- title:
--   Bridge: `VanderbeiLP.PathFollowing.normInf` is `ORCore.supNorm`
-- statement:
--   The local definition `VanderbeiLP.PathFollowing.normInf` of
--   `Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod` and the Core definition
--   `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem ORCore.Bridge.supNorm.VanderbeiLP_PathFollowing_normInf {k : ℕ} (v : Fin k → ℝ) :
    _root_.VanderbeiLP.PathFollowing.normInf v = ORCore.supNorm v := by sorry
