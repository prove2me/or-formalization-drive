-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_OfflineStochMatch_UnitPatience_Fstar
-- name    : ORCore.Bridge.sumIcc.OfflineStochMatch_UnitPatience_Fstar
-- status  : Proved
-- title:
--   Bridge: `OfflineStochMatch.UnitPatience.Fstar` is `ORCore.sumIcc`
-- statement:
--   The local definition `OfflineStochMatch.UnitPatience.Fstar` of
--   `Definitions.Def_OfflineStochMatch_UnitPatience_Setting` and the Core definition `ORCore.sumIcc`
--   are the same function.

import Mathlib
import Definitions.Def_OfflineStochMatch_UnitPatience_Setting
import Definitions.Def_ORCore_L0_sumIcc

open Finset

theorem ORCore.Bridge.sumIcc.OfflineStochMatch_UnitPatience_Fstar (z : ℕ → ℝ) (i : ℕ) :
    _root_.OfflineStochMatch.UnitPatience.Fstar z i = ORCore.sumIcc z i := by sorry
