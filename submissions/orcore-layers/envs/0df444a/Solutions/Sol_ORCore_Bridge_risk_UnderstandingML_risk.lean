-- Prove2me | solution 1 for ORCore.Bridge.risk.UnderstandingML_risk

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_risk

open MeasureTheory

theorem solution {Z : Type*} [MeasurableSpace Z] {Hyp : Type*} (loss : Hyp → Z → ℝ) (D : Measure Z) (h : Hyp) :
    _root_.UnderstandingML.risk loss D h = ORCore.risk loss D h :=
  rfl
