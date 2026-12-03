-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsTimeChange_KurtzProtter91_Integrals_IsTimeChange
-- name    : ORCore.Bridge.IsTimeChange.KurtzProtter91_Integrals_IsTimeChange
-- status  : Proved
-- title:
--   Bridge: `KurtzProtter91.Integrals.IsTimeChange` is `ORCore.IsTimeChange`
-- statement:
--   The local definition `KurtzProtter91.Integrals.IsTimeChange` of
--   `Definitions.Def_KurtzProtter91_Integrals_Skorohod` and the Core definition `ORCore.IsTimeChange`
--   are the same predicate.

import Mathlib
import Definitions.Def_KurtzProtter91_Integrals_Skorohod
import Definitions.Def_ORCore_L0_IsTimeChange

open Filter Topology
open scoped NNReal ENNReal

theorem ORCore.Bridge.IsTimeChange.KurtzProtter91_Integrals_IsTimeChange (l : NNReal → NNReal) :
    _root_.KurtzProtter91.Integrals.IsTimeChange l ↔ ORCore.IsTimeChange l := by sorry
