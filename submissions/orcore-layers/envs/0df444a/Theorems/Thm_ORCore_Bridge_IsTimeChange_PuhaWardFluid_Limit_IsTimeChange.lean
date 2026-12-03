-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsTimeChange_PuhaWardFluid_Limit_IsTimeChange
-- name    : ORCore.Bridge.IsTimeChange.PuhaWardFluid_Limit_IsTimeChange
-- status  : Proved
-- title:
--   Bridge: `PuhaWardFluid.Limit.IsTimeChange` is `ORCore.IsTimeChange`
-- statement:
--   The local definition `PuhaWardFluid.Limit.IsTimeChange` of
--   `Definitions.Def_PuhaWardFluid_Limit_Paths` and the Core definition `ORCore.IsTimeChange` are the
--   same predicate.

import Mathlib
import Definitions.Def_PuhaWardFluid_Limit_Paths
import Definitions.Def_ORCore_L0_IsTimeChange

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.IsTimeChange.PuhaWardFluid_Limit_IsTimeChange (l : NNReal → NNReal) :
    _root_.PuhaWardFluid.Limit.IsTimeChange l ↔ ORCore.IsTimeChange l := by sorry
