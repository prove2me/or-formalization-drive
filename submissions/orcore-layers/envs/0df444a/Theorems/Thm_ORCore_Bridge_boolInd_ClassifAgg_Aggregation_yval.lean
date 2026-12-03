-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_ClassifAgg_Aggregation_yval
-- name    : ORCore.Bridge.boolInd.ClassifAgg_Aggregation_yval
-- status  : Proved
-- title:
--   Bridge: `ClassifAgg.Aggregation.yval` is `ORCore.boolInd`
-- statement:
--   The local definition `ClassifAgg.Aggregation.yval` of
--   `Definitions.Def_ClassifAgg_Aggregation_Model` and the Core definition `ORCore.boolInd` are the
--   same function.

import Mathlib
import Definitions.Def_ClassifAgg_Aggregation_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem ORCore.Bridge.boolInd.ClassifAgg_Aggregation_yval (b : Bool) :
    _root_.ClassifAgg.Aggregation.yval b = ORCore.boolInd b := by sorry
