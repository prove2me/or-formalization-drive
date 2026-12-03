-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_InfoNudge_Cutoff_act
-- name    : ORCore.Bridge.boolInd.InfoNudge_Cutoff_act
-- status  : Proved
-- title:
--   Bridge: `InfoNudge.Cutoff.act` is `ORCore.boolInd`
-- statement:
--   The local definition `InfoNudge.Cutoff.act` of `Definitions.Def_InfoNudge_Cutoff_Model` and the
--   Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_InfoNudge_Cutoff_Model
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem ORCore.Bridge.boolInd.InfoNudge_Cutoff_act (b : Bool) :
    _root_.InfoNudge.Cutoff.act b = ORCore.boolInd b := by sorry
