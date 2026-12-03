-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.LovaszSchrijver_Defect_chi

import Mathlib
import Definitions.Def_LovaszSchrijver_Defect_StableSet
import Definitions.Def_ORCore_L0_indicatorVec

theorem solution {V : Type} [DecidableEq V] (A : Finset V) :
    _root_.LovaszSchrijver.Defect.chi A = ORCore.indicatorVec A :=
  rfl
