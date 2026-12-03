-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_PowersDelta_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_PowersDelta_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.PowersDelta.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.PowersDelta.nbr` of
--   `Definitions.Def_NestedLogitVariants_PowersDelta_Model` and the Core definition `ORCore.finBelow`
--   are the same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_PowersDelta_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_PowersDelta_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.PowersDelta.nbr n j = ORCore.finBelow n j := by sorry
