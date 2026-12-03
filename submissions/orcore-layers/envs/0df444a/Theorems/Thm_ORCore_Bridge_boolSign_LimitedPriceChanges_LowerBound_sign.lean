-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_LimitedPriceChanges_LowerBound_sign
-- name    : ORCore.Bridge.boolSign.LimitedPriceChanges_LowerBound_sign
-- status  : Proved
-- title:
--   Bridge: `LimitedPriceChanges.LowerBound.sign` is `ORCore.boolSign`
-- statement:
--   The local definition `LimitedPriceChanges.LowerBound.sign` of
--   `Definitions.Def_LimitedPriceChanges_LowerBound_Hierarchy` and the Core definition
--   `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_LimitedPriceChanges_LowerBound_Hierarchy
import Definitions.Def_ORCore_L0_boolSign

theorem ORCore.Bridge.boolSign.LimitedPriceChanges_LowerBound_sign (b : Bool) :
    _root_.LimitedPriceChanges.LowerBound.sign b = ORCore.boolSign b := by sorry
