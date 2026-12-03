-- Prove2me | solution 1 for ORCore.Bridge.Shatters.ComputationalLearning_Shatters

import Mathlib
import Definitions.Def_ComputationalLearning_VC
import Definitions.Def_ORCore_L0_Shatters

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (C : Set (X → Bool)) (S : Finset X) :
    _root_.ComputationalLearning.Shatters C S ↔ ORCore.Shatters C S :=
  Iff.rfl
