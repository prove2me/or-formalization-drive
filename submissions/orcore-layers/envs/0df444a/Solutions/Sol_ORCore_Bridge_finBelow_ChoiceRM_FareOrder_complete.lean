-- Prove2me | solution 1 for ORCore.Bridge.finBelow.ChoiceRM_FareOrder_complete

import Mathlib
import Definitions.Def_ChoiceRM_FareOrder_FareOrder
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n k : ℕ) :
    _root_.ChoiceRM.FareOrder.complete n k = ORCore.finBelow n k :=
  rfl
