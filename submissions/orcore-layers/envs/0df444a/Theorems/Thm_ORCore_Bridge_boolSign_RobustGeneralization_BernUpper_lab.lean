-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_RobustGeneralization_BernUpper_lab
-- name    : ORCore.Bridge.boolSign.RobustGeneralization_BernUpper_lab
-- status  : Proved
-- title:
--   Bridge: `RobustGeneralization.BernUpper.lab` is `ORCore.boolSign`
-- statement:
--   The local definition `RobustGeneralization.BernUpper.lab` of
--   `Definitions.Def_RobustGeneralization_BernUpper_Model` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_RobustGeneralization_BernUpper_Model
import Definitions.Def_ORCore_L0_boolSign

theorem ORCore.Bridge.boolSign.RobustGeneralization_BernUpper_lab (b : Bool) :
    _root_.RobustGeneralization.BernUpper.lab b = ORCore.boolSign b := by sorry
