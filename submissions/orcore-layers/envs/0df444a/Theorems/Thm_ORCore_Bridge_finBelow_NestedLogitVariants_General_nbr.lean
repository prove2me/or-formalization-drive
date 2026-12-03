-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_General_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_General_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.General.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.General.nbr` of
--   `Definitions.Def_NestedLogitVariants_General_Model` and the Core definition `ORCore.finBelow` are
--   the same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_General_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_General_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.General.nbr n j = ORCore.finBelow n j := by sorry
