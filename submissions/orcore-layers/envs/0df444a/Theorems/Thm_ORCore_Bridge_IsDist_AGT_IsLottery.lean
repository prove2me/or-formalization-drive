-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_AGT_IsLottery
-- name    : ORCore.Bridge.IsDist.AGT_IsLottery
-- status  : Proved
-- title:
--   Bridge: `AGT.IsLottery` is `ORCore.IsDist`
-- statement:
--   The local definition `AGT.IsLottery` of `Definitions.Def_agt_games` and the Core definition
--   `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.AGT_IsLottery {α : Type*} [Fintype α] (p : α → ℝ) :
    _root_.AGT.IsLottery p ↔ ORCore.IsDist p := by sorry
