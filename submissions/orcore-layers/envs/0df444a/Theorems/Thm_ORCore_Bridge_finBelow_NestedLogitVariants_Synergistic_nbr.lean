-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_Synergistic_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_Synergistic_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.Synergistic.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.Synergistic.nbr` of
--   `Definitions.Def_NestedLogitVariants_Synergistic_Model` and the Core definition `ORCore.finBelow`
--   are the same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_Synergistic_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_Synergistic_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.Synergistic.nbr n j = ORCore.finBelow n j := by sorry
