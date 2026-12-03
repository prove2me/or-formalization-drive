-- Prove2me | solution 1 for ORCore.Bridge.restrictions.ComputationalLearning_restrictions

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L0_restrictions

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) (S : Finset X) :
    _root_.ComputationalLearning.restrictions C S = ORCore.restrictions C S :=
  rfl
