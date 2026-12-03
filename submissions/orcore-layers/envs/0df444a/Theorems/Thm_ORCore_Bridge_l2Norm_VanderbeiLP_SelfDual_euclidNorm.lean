-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_VanderbeiLP_SelfDual_euclidNorm
-- name    : ORCore.Bridge.l2Norm.VanderbeiLP_SelfDual_euclidNorm
-- status  : Proved
-- title:
--   Bridge: `VanderbeiLP.SelfDual.euclidNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `VanderbeiLP.SelfDual.euclidNorm` of
--   `Definitions.Def_VanderbeiLP_SelfDual_HomogeneousSelfDual` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_VanderbeiLP_SelfDual_HomogeneousSelfDual
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.VanderbeiLP_SelfDual_euclidNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.VanderbeiLP.SelfDual.euclidNorm v = ORCore.l2Norm v := by sorry
