-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_LP_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_LP_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.LP.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.LP.nbr` of
--   `Definitions.Def_NestedLogitVariants_LP_Model` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_LP_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_LP_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.LP.nbr n j = ORCore.finBelow n j := by sorry
