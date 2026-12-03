-- Prove2me | solution 1 for ORCore.Bridge.empRisk.UnderstandingML_empRisk

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_empRisk

open MeasureTheory

theorem solution {Z : Type*} [MeasurableSpace Z] {Hyp : Type*} (loss : Hyp → Z → ℝ) {m : ℕ} (S : Fin m → Z) (h : Hyp) :
    _root_.UnderstandingML.empRisk loss S h = ORCore.empRisk loss S h :=
  rfl
