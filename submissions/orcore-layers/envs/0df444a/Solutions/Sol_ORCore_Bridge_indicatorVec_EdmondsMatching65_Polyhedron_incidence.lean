-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.EdmondsMatching65_Polyhedron_incidence

import Mathlib
import Definitions.Def_EdmondsMatching65_Polyhedron_Graph
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {E : Type*} [Fintype E] [DecidableEq E] (M : Finset E) :
    _root_.EdmondsMatching65.Polyhedron.incidence M = ORCore.indicatorVec M :=
  rfl
