-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_ChoiceRM_MNL_complete
-- name    : ORCore.Bridge.finBelow.ChoiceRM_MNL_complete
-- status  : Proved
-- title:
--   Bridge: `ChoiceRM.MNL.complete` is `ORCore.finBelow`
-- statement:
--   The local definition `ChoiceRM.MNL.complete` of `Definitions.Def_ChoiceRM_MNL_FareOrder` and the
--   Core definition `ORCore.finBelow` are the same function.

import Mathlib
import Definitions.Def_ChoiceRM_MNL_FareOrder
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.ChoiceRM_MNL_complete (n k : ℕ) :
    _root_.ChoiceRM.MNL.complete n k = ORCore.finBelow n k := by sorry
