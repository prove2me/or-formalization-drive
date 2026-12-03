-- Prove2me | solution 1 for ORCore.Bridge.sumOn.Disjunctive_ExtendedFormulations_xSum

import Mathlib
import Definitions.Def_Disjunctive_ExtendedFormulations_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem solution {V : Type*} (x : V → ℝ) (S : Finset V) :
    _root_.Disjunctive.ExtendedFormulations.xSum x S = ORCore.sumOn x S :=
  rfl
