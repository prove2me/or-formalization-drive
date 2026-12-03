-- Prove2me | solution 1 for ORCore.Bridge.boolSign.InfoGen_HighProb_sgn

import Mathlib
import Definitions.Def_InfoGen_HighProb_Setting
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem solution (r : Bool) :
    _root_.InfoGen.HighProb.sgn r = ORCore.boolSign r :=
  rfl
