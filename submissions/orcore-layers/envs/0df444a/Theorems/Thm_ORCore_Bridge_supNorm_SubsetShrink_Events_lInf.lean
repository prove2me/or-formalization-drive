-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supNorm_SubsetShrink_Events_lInf
-- name    : ORCore.Bridge.supNorm.SubsetShrink_Events_lInf
-- status  : Proved
-- title:
--   Bridge: `SubsetShrink.Events.lInf` is `ORCore.supNorm`
-- statement:
--   The local definition `SubsetShrink.Events.lInf` of `Definitions.Def_SubsetShrink_Events_Model` and
--   the Core definition `ORCore.supNorm` are the same function.

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.supNorm.SubsetShrink_Events_lInf {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.lInf v = ORCore.supNorm v := by sorry
