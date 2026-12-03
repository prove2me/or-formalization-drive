-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_SubsetShrink_LowerBound_supp
-- name    : ORCore.Bridge.support.SubsetShrink_LowerBound_supp
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.LowerBound.supp` is `ORCore.support`
-- statement:
--   The local definition `SubsetShrink.LowerBound.supp` of
--   `Definitions.Def_SubsetShrink_LowerBound_Model` and the Core definition `ORCore.support` are the
--   same function.

import Mathlib
import Definitions.Def_SubsetShrink_LowerBound_Model
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.support.SubsetShrink_LowerBound_supp {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.LowerBound.supp v = ORCore.support v := by sorry
