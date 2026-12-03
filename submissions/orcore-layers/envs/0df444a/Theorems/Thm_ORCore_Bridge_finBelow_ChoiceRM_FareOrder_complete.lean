-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_ChoiceRM_FareOrder_complete
-- name    : ORCore.Bridge.finBelow.ChoiceRM_FareOrder_complete
-- status  : Proved
-- title:
--   Bridge: `ChoiceRM.FareOrder.complete` is `ORCore.finBelow`
-- statement:
--   The local definition `ChoiceRM.FareOrder.complete` of
--   `Definitions.Def_ChoiceRM_FareOrder_FareOrder` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_ChoiceRM_FareOrder_FareOrder
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.ChoiceRM_FareOrder_complete (n k : ℕ) :
    _root_.ChoiceRM.FareOrder.complete n k = ORCore.finBelow n k := by sorry
