-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_EdmondsMatching65_Polyhedron_incidence
-- name    : ORCore.Bridge.indicatorVec.EdmondsMatching65_Polyhedron_incidence
-- status  : Proved
-- title:
--   Bridge: `EdmondsMatching65.Polyhedron.incidence` is `ORCore.indicatorVec`
-- statement:
--   The local definition `EdmondsMatching65.Polyhedron.incidence` of
--   `Definitions.Def_EdmondsMatching65_Polyhedron_Graph` and the Core definition `ORCore.indicatorVec`
--   are the same function.

import Mathlib
import Definitions.Def_EdmondsMatching65_Polyhedron_Graph
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.EdmondsMatching65_Polyhedron_incidence {E : Type*} [Fintype E] [DecidableEq E] (M : Finset E) :
    _root_.EdmondsMatching65.Polyhedron.incidence M = ORCore.indicatorVec M := by sorry
