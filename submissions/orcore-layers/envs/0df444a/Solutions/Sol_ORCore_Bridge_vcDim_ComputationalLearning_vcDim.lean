-- Prove2me | solution 1 for ORCore.Bridge.vcDim.ComputationalLearning_vcDim

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L1_vcDim

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) :
    _root_.ComputationalLearning.vcDim C = ORCore.vcDim C :=
  rfl
