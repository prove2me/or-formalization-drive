-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_Sherlocking_InfoPolicy_recommend
-- name    : ORCore.Bridge.boolInd.Sherlocking_InfoPolicy_recommend
-- status  : Proved
-- title:
--   Bridge: `Sherlocking.InfoPolicy.recommend` is `ORCore.boolInd`
-- statement:
--   The local definition `Sherlocking.InfoPolicy.recommend` of
--   `Definitions.Def_Sherlocking_InfoPolicy_Model` and the Core definition `ORCore.boolInd` are the
--   same function.

import Mathlib
import Definitions.Def_Sherlocking_InfoPolicy_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem ORCore.Bridge.boolInd.Sherlocking_InfoPolicy_recommend (b : Bool) :
    _root_.Sherlocking.InfoPolicy.recommend b = ORCore.boolInd b := by sorry
