-- Prove2me | solution 1 for ORCore.Bridge.labeledLaw.ComputationalLearning_exampleLaw

import Mathlib
import Definitions.Def_ComputationalLearning_PAC
import Definitions.Def_ORCore_L0_labeledLaw

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (D : Measure X) (c : X → Bool) :
    _root_.ComputationalLearning.exampleLaw D c = ORCore.labeledLaw D c :=
  rfl
