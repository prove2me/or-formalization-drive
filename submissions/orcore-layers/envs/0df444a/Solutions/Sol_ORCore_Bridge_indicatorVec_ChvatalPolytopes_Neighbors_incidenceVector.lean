-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.ChvatalPolytopes_Neighbors_incidenceVector

import Mathlib
import Definitions.Def_ChvatalPolytopes_Neighbors_StablePolytope
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type*} [DecidableEq V] (s : Finset V) :
    _root_.ChvatalPolytopes.Neighbors.incidenceVector s = ORCore.indicatorVec s :=
  rfl
