-- Prove2me | solution 1 for ORCore.Bridge.boolInd.Sherlocking_InfoPolicy_recommend

import Mathlib
import Definitions.Def_Sherlocking_InfoPolicy_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem solution (b : Bool) :
    _root_.Sherlocking.InfoPolicy.recommend b = ORCore.boolInd b :=
  rfl
