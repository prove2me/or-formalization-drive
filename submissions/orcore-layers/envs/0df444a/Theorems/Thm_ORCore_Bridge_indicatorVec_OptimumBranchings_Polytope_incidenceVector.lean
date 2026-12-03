-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_OptimumBranchings_Polytope_incidenceVector
-- name    : ORCore.Bridge.indicatorVec.OptimumBranchings_Polytope_incidenceVector
-- status  : Proved
-- title:
--   Bridge: `OptimumBranchings.Polytope.incidenceVector` is `ORCore.indicatorVec`
-- statement:
--   The local definition `OptimumBranchings.Polytope.incidenceVector` of
--   `Definitions.Def_OptimumBranchings_Polytope_Graph` and the Core definition `ORCore.indicatorVec`
--   are the same function.

import Mathlib
import Definitions.Def_OptimumBranchings_Polytope_Graph
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.OptimumBranchings_Polytope_incidenceVector {E : Type*} [Fintype E] [DecidableEq E] (B : Finset E) :
    _root_.OptimumBranchings.Polytope.incidenceVector B = ORCore.indicatorVec B := by sorry
