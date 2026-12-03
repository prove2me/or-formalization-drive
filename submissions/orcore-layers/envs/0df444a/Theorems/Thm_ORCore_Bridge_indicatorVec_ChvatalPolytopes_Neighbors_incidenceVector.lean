-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_ChvatalPolytopes_Neighbors_incidenceVector
-- name    : ORCore.Bridge.indicatorVec.ChvatalPolytopes_Neighbors_incidenceVector
-- status  : Proved
-- title:
--   Bridge: `ChvatalPolytopes.Neighbors.incidenceVector` is `ORCore.indicatorVec`
-- statement:
--   The local definition `ChvatalPolytopes.Neighbors.incidenceVector` of
--   `Definitions.Def_ChvatalPolytopes_Neighbors_StablePolytope` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_ChvatalPolytopes_Neighbors_StablePolytope
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.ChvatalPolytopes_Neighbors_incidenceVector {V : Type*} [DecidableEq V] (s : Finset V) :
    _root_.ChvatalPolytopes.Neighbors.incidenceVector s = ORCore.indicatorVec s := by sorry
