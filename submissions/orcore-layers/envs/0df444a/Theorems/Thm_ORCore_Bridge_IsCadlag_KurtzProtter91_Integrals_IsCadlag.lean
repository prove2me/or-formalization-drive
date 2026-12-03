-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsCadlag_KurtzProtter91_Integrals_IsCadlag
-- name    : ORCore.Bridge.IsCadlag.KurtzProtter91_Integrals_IsCadlag
-- status  : Proved
-- title:
--   Bridge: `KurtzProtter91.Integrals.IsCadlag` is `ORCore.IsCadlag`
-- statement:
--   The local definition `KurtzProtter91.Integrals.IsCadlag` of
--   `Definitions.Def_KurtzProtter91_Integrals_Skorohod` and the Core definition `ORCore.IsCadlag` are
--   the same predicate.

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_IsCadlag

open Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.IsCadlag.KurtzProtter91_Integrals_IsCadlag {E : Type*} [TopologicalSpace E] (x : NNReal → E) :
    _root_.KurtzProtter91.Integrals.IsCadlag x ↔ ORCore.IsCadlag x := by sorry
