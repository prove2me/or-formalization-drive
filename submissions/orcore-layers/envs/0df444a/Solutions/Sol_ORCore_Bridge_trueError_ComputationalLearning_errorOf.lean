-- Prove2me | solution 1 for ORCore.Bridge.trueError.ComputationalLearning_errorOf

import Mathlib
import Definitions.Def_ComputationalLearning_PAC
import Definitions.Def_ORCore_L0_trueError

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (D : Measure X) (c h : X → Bool) :
    _root_.ComputationalLearning.errorOf D c h = ORCore.trueError D c h :=
  rfl
