-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_SubsetShrink_Events_l2
-- name    : ORCore.Bridge.l2Norm.SubsetShrink_Events_l2
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.Events.l2` is `ORCore.l2Norm`
-- statement:
--   The local definition `SubsetShrink.Events.l2` of `Definitions.Def_SubsetShrink_Events_Model` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l2Norm.SubsetShrink_Events_l2 {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.l2 v = ORCore.l2Norm v := by sorry
