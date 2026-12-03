-- Prove2me | solution 1 for ORCore.Bridge.finBelow.NestedLogitVariants_PartialCompetitive_nbr

import Mathlib
import Definitions.Def_NestedLogitVariants_PartialCompetitive_Model
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n j : ℕ) :
    _root_.NestedLogitVariants.PartialCompetitive.nbr n j = ORCore.finBelow n j :=
  rfl
