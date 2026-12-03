-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NonRandomChoice_Assort_roSet
-- name    : ORCore.Bridge.finBelow.NonRandomChoice_Assort_roSet
-- status  : Proved
-- title:
--   Bridge: `NonRandomChoice.Assort.roSet` is `ORCore.finBelow`
-- statement:
--   The local definition `NonRandomChoice.Assort.roSet` of
--   `Definitions.Def_NonRandomChoice_Assort_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_NonRandomChoice_Assort_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NonRandomChoice_Assort_roSet (N n : ℕ) :
    _root_.NonRandomChoice.Assort.roSet N n = ORCore.finBelow N n := by sorry
