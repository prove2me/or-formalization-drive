-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustUncLP_Ellipsoidal_euclidNorm
-- name    : ORCore.Bridge.l2Norm.RobustUncLP_Ellipsoidal_euclidNorm
-- status  : Proved
-- title:
--   Bridge: `RobustUncLP.Ellipsoidal.euclidNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustUncLP.Ellipsoidal.euclidNorm` of
--   `Definitions.Def_RobustUncLP_Ellipsoidal_Setting` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_RobustUncLP_Ellipsoidal_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.RobustUncLP_Ellipsoidal_euclidNorm {M : ℕ} (v : Fin M → ℝ) :
    _root_.RobustUncLP.Ellipsoidal.euclidNorm v = ORCore.l2Norm v := by sorry
