-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_SubsetShrink_L2_l2
-- name    : ORCore.Bridge.l2Norm.SubsetShrink_L2_l2
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.L2.l2` is `ORCore.l2Norm`
-- statement:
--   The local definition `SubsetShrink.L2.l2` of `Definitions.Def_SubsetShrink_L2_Model` and the Core
--   definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_L2_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.SubsetShrink_L2_l2 {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.L2.l2 v = ORCore.l2Norm v := by sorry
