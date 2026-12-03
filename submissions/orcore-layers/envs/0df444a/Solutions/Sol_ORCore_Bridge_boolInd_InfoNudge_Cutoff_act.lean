-- Prove2me | solution 1 for ORCore.Bridge.boolInd.InfoNudge_Cutoff_act

import Mathlib
import Definitions.Def_InfoNudge_Cutoff_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem solution (b : Bool) :
    _root_.InfoNudge.Cutoff.act b = ORCore.boolInd b :=
  rfl
