-- Prove2me | solution 1 for ORCore.Bridge.trueError.UnderstandingML_trueError

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_trueError

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (D : Measure X) (f h : X → Bool) :
    _root_.UnderstandingML.trueError D f h = ORCore.trueError D f h :=
  rfl
