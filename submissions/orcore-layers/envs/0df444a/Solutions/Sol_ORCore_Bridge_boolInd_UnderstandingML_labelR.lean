-- Prove2me | solution 1 for ORCore.Bridge.boolInd.UnderstandingML_labelR

import Mathlib
import Definitions.Def_UnderstandingML_Online
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory
open scoped InnerProductSpace

theorem solution (y : Bool) :
    _root_.UnderstandingML.labelR y = ORCore.boolInd y :=
  rfl
