-- Prove2me | solution 1 for ORCore.Bridge.finBelow.NestedLogitVariants_PowersDelta_nbr

import Mathlib
import Definitions.Def_NestedLogitVariants_PowersDelta_Model
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n j : ℕ) :
    _root_.NestedLogitVariants.PowersDelta.nbr n j = ORCore.finBelow n j :=
  rfl
