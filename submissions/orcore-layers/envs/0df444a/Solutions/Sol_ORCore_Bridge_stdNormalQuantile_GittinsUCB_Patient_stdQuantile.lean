-- Prove2me | solution 1 for ORCore.Bridge.stdNormalQuantile.GittinsUCB_Patient_stdQuantile

import Mathlib
import Definitions.Def_GittinsUCB_Patient_Model
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory NNReal

theorem solution (γ : ℝ) :
    _root_.GittinsUCB.Patient.stdQuantile γ = ORCore.stdNormalQuantile γ :=
  rfl
