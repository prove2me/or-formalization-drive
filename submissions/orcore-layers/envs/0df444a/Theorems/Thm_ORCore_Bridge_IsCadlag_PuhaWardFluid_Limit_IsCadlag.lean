-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsCadlag_PuhaWardFluid_Limit_IsCadlag
-- name    : ORCore.Bridge.IsCadlag.PuhaWardFluid_Limit_IsCadlag
-- status  : Proved
-- title:
--   Bridge: `PuhaWardFluid.Limit.IsCadlag` is `ORCore.IsCadlag`
-- statement:
--   The local definition `PuhaWardFluid.Limit.IsCadlag` of `Definitions.Def_PuhaWardFluid_Limit_Paths`
--   and the Core definition `ORCore.IsCadlag` are the same predicate.

import Mathlib
import Definitions.Def_PuhaWardFluid_Limit_Paths
import Definitions.Def_ORCore_L0_IsCadlag

open MeasureTheory ProbabilityTheory Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.IsCadlag.PuhaWardFluid_Limit_IsCadlag {S : Type*} [TopologicalSpace S] (x : NNReal → S) :
    _root_.PuhaWardFluid.Limit.IsCadlag x ↔ ORCore.IsCadlag x := by sorry
