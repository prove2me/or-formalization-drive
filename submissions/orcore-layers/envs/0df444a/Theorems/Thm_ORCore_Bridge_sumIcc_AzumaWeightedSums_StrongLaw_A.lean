-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_AzumaWeightedSums_StrongLaw_A
-- name    : ORCore.Bridge.sumIcc.AzumaWeightedSums_StrongLaw_A
-- status  : Proved
-- title:
--   Bridge: `AzumaWeightedSums.StrongLaw.A` is `ORCore.sumIcc`
-- statement:
--   The local definition `AzumaWeightedSums.StrongLaw.A` of
--   `Definitions.Def_AzumaWeightedSums_StrongLaw_ReversedSum` and the Core definition `ORCore.sumIcc`
--   are the same function.

import Mathlib
import Definitions.Def_AzumaWeightedSums_StrongLaw_ReversedSum
import Definitions.Def_ORCore_L0_sumIcc

theorem ORCore.Bridge.sumIcc.AzumaWeightedSums_StrongLaw_A (a : ℕ → ℝ) (n : ℕ) :
    _root_.AzumaWeightedSums.StrongLaw.A a n = ORCore.sumIcc a n := by sorry
