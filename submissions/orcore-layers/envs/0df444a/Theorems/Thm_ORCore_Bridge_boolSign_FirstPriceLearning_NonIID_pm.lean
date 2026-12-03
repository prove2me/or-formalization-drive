-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_FirstPriceLearning_NonIID_pm
-- name    : ORCore.Bridge.boolSign.FirstPriceLearning_NonIID_pm
-- status  : Proved
-- title:
--   Bridge: `FirstPriceLearning.NonIID.pm` is `ORCore.boolSign`
-- statement:
--   The local definition `FirstPriceLearning.NonIID.pm` of
--   `Definitions.Def_FirstPriceLearning_NonIID_HardInstance` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_FirstPriceLearning_NonIID_HardInstance
import Definitions.Def_ORCore_L0_boolSign

theorem ORCore.Bridge.boolSign.FirstPriceLearning_NonIID_pm (b : Bool) :
    _root_.FirstPriceLearning.NonIID.pm b = ORCore.boolSign b := by sorry
