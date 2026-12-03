-- Prove2me | solution 1 for ORCore.Bridge.stdNormalCdf.GittinsUCB_Patient_stdCdf

import Mathlib
import Definitions.Def_GittinsUCB_Patient_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory NNReal

theorem solution (z : ℝ) :
    _root_.GittinsUCB.Patient.stdCdf z = ORCore.stdNormalCdf z :=
  rfl
