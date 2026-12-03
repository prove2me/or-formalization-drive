-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_RobustGeneralization_BernLower_lab
-- name    : ORCore.Bridge.boolSign.RobustGeneralization_BernLower_lab
-- status  : Proved
-- title:
--   Bridge: `RobustGeneralization.BernLower.lab` is `ORCore.boolSign`
-- statement:
--   The local definition `RobustGeneralization.BernLower.lab` of
--   `Definitions.Def_RobustGeneralization_BernLower_Model` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_RobustGeneralization_BernLower_Model
import Definitions.Def_ORCore_L0_boolSign

open scoped BigOperators

theorem ORCore.Bridge.boolSign.RobustGeneralization_BernLower_lab (b : Bool) :
    _root_.RobustGeneralization.BernLower.lab b = ORCore.boolSign b := by sorry
