-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.Disjunctive_ExtendedFormulations_IncidenceVec_2

import Mathlib
import Definitions.Def_Disjunctive_ExtendedFormulations_Basic_v2
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type*} [DecidableEq V] (W : Finset V) :
    _root_.Disjunctive.ExtendedFormulations.IncidenceVec W = ORCore.indicatorVec W :=
  rfl
