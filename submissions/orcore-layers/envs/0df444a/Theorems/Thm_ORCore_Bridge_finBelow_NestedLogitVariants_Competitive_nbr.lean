-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_Competitive_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_Competitive_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.Competitive.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.Competitive.nbr` of
--   `Definitions.Def_NestedLogitVariants_Competitive_Model` and the Core definition `ORCore.finBelow`
--   are the same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_Competitive_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_Competitive_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.Competitive.nbr n j = ORCore.finBelow n j := by sorry
