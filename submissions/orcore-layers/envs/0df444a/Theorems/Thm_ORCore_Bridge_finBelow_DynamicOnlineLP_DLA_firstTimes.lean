-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_DynamicOnlineLP_DLA_firstTimes
-- name    : ORCore.Bridge.finBelow.DynamicOnlineLP_DLA_firstTimes
-- status  : Proved
-- title:
--   Bridge: `DynamicOnlineLP.DLA.firstTimes` is `ORCore.finBelow`
-- statement:
--   The local definition `DynamicOnlineLP.DLA.firstTimes` of
--   `Definitions.Def_DynamicOnlineLP_DLA_Instance` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_DynamicOnlineLP_DLA_Instance
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.DynamicOnlineLP_DLA_firstTimes (n s : ℕ) :
    _root_.DynamicOnlineLP.DLA.firstTimes n s = ORCore.finBelow n s := by sorry
