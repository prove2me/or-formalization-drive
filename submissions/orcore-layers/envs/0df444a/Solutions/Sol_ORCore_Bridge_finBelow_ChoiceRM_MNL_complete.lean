-- Prove2me | solution 1 for ORCore.Bridge.finBelow.ChoiceRM_MNL_complete

import Mathlib
import Definitions.Def_ChoiceRM_MNL_FareOrder
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n k : ℕ) :
    _root_.ChoiceRM.MNL.complete n k = ORCore.finBelow n k :=
  rfl
