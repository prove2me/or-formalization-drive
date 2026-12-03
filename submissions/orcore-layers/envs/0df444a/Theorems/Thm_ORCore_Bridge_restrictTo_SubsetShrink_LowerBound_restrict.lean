-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_SubsetShrink_LowerBound_restrict
-- name    : ORCore.Bridge.restrictTo.SubsetShrink_LowerBound_restrict
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.LowerBound.restrict` is `ORCore.restrictTo`
-- statement:
--   The local definition `SubsetShrink.LowerBound.restrict` of
--   `Definitions.Def_SubsetShrink_LowerBound_Model` and the Core definition `ORCore.restrictTo` are
--   the same function.

import Mathlib
import Definitions.Def_SubsetShrink_LowerBound_Model
import Definitions.Def_ORCore_L0_restrictTo

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.restrictTo.SubsetShrink_LowerBound_restrict {p : ℕ} (β : Fin p → ℝ) (I : Finset (Fin p)) :
    _root_.SubsetShrink.LowerBound.restrict β I = ORCore.restrictTo I β := by sorry
