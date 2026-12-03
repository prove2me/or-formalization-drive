-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.OptimumBranchings_Polytope_incidenceVector

import Mathlib
import Definitions.Def_OptimumBranchings_Polytope_Graph
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {E : Type*} [Fintype E] [DecidableEq E] (B : Finset E) :
    _root_.OptimumBranchings.Polytope.incidenceVector B = ORCore.indicatorVec B :=
  rfl
