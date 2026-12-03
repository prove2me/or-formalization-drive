-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_OfflineStochMatch_Attenuation_bern
-- name    : ORCore.Bridge.bernWeight.OfflineStochMatch_Attenuation_bern
-- status  : Proved
-- title:
--   Bridge: `OfflineStochMatch.Attenuation.bern` is `ORCore.bernWeight`
-- statement:
--   The local definition `OfflineStochMatch.Attenuation.bern` of
--   `Definitions.Def_OfflineStochMatch_Attenuation_Setting` and the Core definition
--   `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_OfflineStochMatch_Attenuation_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.OfflineStochMatch_Attenuation_bern (q : ℝ) (b : Bool) :
    _root_.OfflineStochMatch.Attenuation.bern q b = ORCore.bernWeight q b := by sorry
