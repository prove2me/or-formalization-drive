-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.ChvatalPolytopes_Perfect_incidenceVector

import Mathlib
import Definitions.Def_ChvatalPolytopes_Perfect_StablePolytope
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type*} [DecidableEq V] (s : Finset V) :
    _root_.ChvatalPolytopes.Perfect.incidenceVector s = ORCore.indicatorVec s :=
  rfl
