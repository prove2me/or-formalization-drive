-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.OfflineStochMatch_InfinitePatience_bern

import Mathlib
import Definitions.Def_OfflineStochMatch_InfinitePatience_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (q : ℝ) (b : Bool) :
    _root_.OfflineStochMatch.InfinitePatience.bern q b = ORCore.bernWeight q b :=
  rfl
