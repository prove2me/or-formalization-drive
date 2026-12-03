-- Prove2me | solution 1 for ORCore.Bridge.boolSign.StochLinOpt_LowerBound_signVal

import Mathlib
import Definitions.Def_StochLinOpt_LowerBound_circleBandit
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory Matrix

theorem solution (b : Bool) :
    _root_.StochLinOpt.LowerBound.signVal b = ORCore.boolSign b :=
  rfl
