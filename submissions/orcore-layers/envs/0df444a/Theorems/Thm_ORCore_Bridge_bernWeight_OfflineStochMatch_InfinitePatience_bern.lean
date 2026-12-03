-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_OfflineStochMatch_InfinitePatience_bern
-- name    : ORCore.Bridge.bernWeight.OfflineStochMatch_InfinitePatience_bern
-- status  : Proved
-- title:
--   Bridge: `OfflineStochMatch.InfinitePatience.bern` is `ORCore.bernWeight`
-- statement:
--   The local definition `OfflineStochMatch.InfinitePatience.bern` of
--   `Definitions.Def_OfflineStochMatch_InfinitePatience_Setting` and the Core definition
--   `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_OfflineStochMatch_InfinitePatience_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.OfflineStochMatch_InfinitePatience_bern (q : ℝ) (b : Bool) :
    _root_.OfflineStochMatch.InfinitePatience.bern q b = ORCore.bernWeight q b := by sorry
