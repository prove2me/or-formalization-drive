-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.LovaszSchrijver_NPlus_chi

import Mathlib
import Definitions.Def_LovaszSchrijver_NPlus_StableSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type} [DecidableEq V] (A : Finset V) :
    _root_.LovaszSchrijver.NPlus.chi A = ORCore.indicatorVec A :=
  rfl
