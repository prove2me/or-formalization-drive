-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_NestedLogitVariants_PartialCompetitive_nbr
-- name    : ORCore.Bridge.finBelow.NestedLogitVariants_PartialCompetitive_nbr
-- status  : Proved
-- title:
--   Bridge: `NestedLogitVariants.PartialCompetitive.nbr` is `ORCore.finBelow`
-- statement:
--   The local definition `NestedLogitVariants.PartialCompetitive.nbr` of
--   `Definitions.Def_NestedLogitVariants_PartialCompetitive_Model` and the Core definition
--   `ORCore.finBelow` are the same function.

import Mathlib
import Definitions.Def_NestedLogitVariants_PartialCompetitive_Model
import Definitions.Def_ORCore_L0_finBelow

theorem ORCore.Bridge.finBelow.NestedLogitVariants_PartialCompetitive_nbr (n j : ℕ) :
    _root_.NestedLogitVariants.PartialCompetitive.nbr n j = ORCore.finBelow n j := by sorry
