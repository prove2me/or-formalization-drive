-- Prove2me | solution 1 for ORCore.Bridge.boolSign.UnderstandingML_sgn

import Mathlib
import Definitions.Def_UnderstandingML_Boosting
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem solution (b : Bool) :
    _root_.UnderstandingML.sgn b = ORCore.boolSign b :=
  rfl
