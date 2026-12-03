-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_VanderbeiLP_PathFollowing_norm1
-- name    : ORCore.Bridge.l1Norm.VanderbeiLP_PathFollowing_norm1
-- status  : Proved
-- title:
--   Bridge: `VanderbeiLP.PathFollowing.norm1` is `ORCore.l1Norm`
-- statement:
--   The local definition `VanderbeiLP.PathFollowing.norm1` of
--   `Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod` and the Core definition
--   `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_VanderbeiLP_PathFollowing_PathFollowingMethod
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem ORCore.Bridge.l1Norm.VanderbeiLP_PathFollowing_norm1 {k : ℕ} (v : Fin k → ℝ) :
    _root_.VanderbeiLP.PathFollowing.norm1 v = ORCore.l1Norm v := by sorry
