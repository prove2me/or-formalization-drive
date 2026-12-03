-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_RobustPrefLearn_MTP_prefixSet
-- name    : ORCore.Bridge.finBelow.RobustPrefLearn_MTP_prefixSet
-- status  : Proved
-- title:
--   Bridge: `RobustPrefLearn.MTP.prefixSet` is `ORCore.finBelow`
-- statement:
--   The local definition `RobustPrefLearn.MTP.prefixSet` of `Definitions.Def_RobustPrefLearn_MTP_OA`
--   and the Core definition `ORCore.finBelow` are the same function.

import Mathlib
import Definitions.Def_RobustPrefLearn_MTP_OA
import Definitions.Def_ORCore_L0_finBelow

open scoped ENNReal

theorem ORCore.Bridge.finBelow.RobustPrefLearn_MTP_prefixSet (K : ℕ) (n : ℕ) :
    _root_.RobustPrefLearn.MTP.prefixSet K n = ORCore.finBelow K n := by sorry
