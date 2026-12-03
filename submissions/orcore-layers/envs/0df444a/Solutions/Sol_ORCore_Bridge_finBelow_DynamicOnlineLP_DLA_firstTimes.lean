-- Prove2me | solution 1 for ORCore.Bridge.finBelow.DynamicOnlineLP_DLA_firstTimes

import Mathlib
import Definitions.Def_DynamicOnlineLP_DLA_Instance
import Definitions.Def_ORCore_L0_finBelow

theorem solution (n s : ℕ) :
    _root_.DynamicOnlineLP.DLA.firstTimes n s = ORCore.finBelow n s :=
  rfl
