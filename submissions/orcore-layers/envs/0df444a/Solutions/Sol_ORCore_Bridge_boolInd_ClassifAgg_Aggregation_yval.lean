-- Prove2me | solution 1 for ORCore.Bridge.boolInd.ClassifAgg_Aggregation_yval

import Mathlib
import Definitions.Def_ClassifAgg_Aggregation_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem solution (b : Bool) :
    _root_.ClassifAgg.Aggregation.yval b = ORCore.boolInd b :=
  rfl
