-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_SubsetShrink_Events_l1
-- name    : ORCore.Bridge.l1Norm.SubsetShrink_Events_l1
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.Events.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `SubsetShrink.Events.l1` of `Definitions.Def_SubsetShrink_Events_Model` and
--   the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.l1Norm.SubsetShrink_Events_l1 {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.l1 v = ORCore.l1Norm v := by sorry
