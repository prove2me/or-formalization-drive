-- Prove2me | solution 1 for ORCore.Bridge.labeledLaw.UnderstandingML_labeledLaw

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_labeledLaw

open MeasureTheory

theorem solution {X : Type*} [MeasurableSpace X] (D : Measure X) (f : X → Bool) :
    _root_.UnderstandingML.labeledLaw D f = ORCore.labeledLaw D f :=
  rfl
