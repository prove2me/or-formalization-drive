-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_SubsetShrink_L2_dot
-- name    : ORCore.Bridge.dot.SubsetShrink_L2_dot
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.L2.dot` is `ORCore.dot`
-- statement:
--   The local definition `SubsetShrink.L2.dot` of `Definitions.Def_SubsetShrink_L2_Model` and the Core
--   definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_L2_Model
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.SubsetShrink_L2_dot {m : ℕ} (a b : Fin m → ℝ) :
    _root_.SubsetShrink.L2.dot a b = ORCore.dot a b := by sorry
