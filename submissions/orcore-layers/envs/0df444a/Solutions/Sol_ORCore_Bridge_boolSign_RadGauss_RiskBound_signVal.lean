-- Prove2me | solution 1 for ORCore.Bridge.boolSign.RadGauss_RiskBound_signVal

import Mathlib
import Definitions.Def_RadGauss_RiskBound_rademacherComplexity
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory
open scoped ENNReal

theorem solution (b : Bool) :
    _root_.RadGauss.RiskBound.signVal b = ORCore.boolSign b :=
  rfl
