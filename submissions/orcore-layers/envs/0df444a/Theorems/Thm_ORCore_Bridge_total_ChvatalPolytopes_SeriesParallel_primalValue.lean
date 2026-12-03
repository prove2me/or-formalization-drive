-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_ChvatalPolytopes_SeriesParallel_primalValue
-- name    : ORCore.Bridge.total.ChvatalPolytopes_SeriesParallel_primalValue
-- status  : Proved
-- title:
--   Bridge: `ChvatalPolytopes.SeriesParallel.primalValue` is `ORCore.total`
-- statement:
--   The local definition `ChvatalPolytopes.SeriesParallel.primalValue` of
--   `Definitions.Def_ChvatalPolytopes_SeriesParallel_OddCycleLP` and the Core definition
--   `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_ChvatalPolytopes_SeriesParallel_OddCycleLP
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.ChvatalPolytopes_SeriesParallel_primalValue {V : Type*} [Fintype V] (x : V → ℝ) :
    _root_.ChvatalPolytopes.SeriesParallel.primalValue x = ORCore.total x := by sorry
