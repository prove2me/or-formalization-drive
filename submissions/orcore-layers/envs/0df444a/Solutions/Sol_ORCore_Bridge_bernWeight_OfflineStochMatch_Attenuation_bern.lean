-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.OfflineStochMatch_Attenuation_bern

import Mathlib
import Definitions.Def_OfflineStochMatch_Attenuation_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (q : ℝ) (b : Bool) :
    _root_.OfflineStochMatch.Attenuation.bern q b = ORCore.bernWeight q b :=
  rfl
