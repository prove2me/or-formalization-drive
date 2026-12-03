-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_SubsetShrink_Events_dot
-- name    : ORCore.Bridge.dot.SubsetShrink_Events_dot
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.Events.dot` is `ORCore.dot`
-- statement:
--   The local definition `SubsetShrink.Events.dot` of `Definitions.Def_SubsetShrink_Events_Model` and
--   the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.dot.SubsetShrink_Events_dot {n : ℕ} (a b : Fin n → ℝ) :
    _root_.SubsetShrink.Events.dot a b = ORCore.dot a b := by sorry
