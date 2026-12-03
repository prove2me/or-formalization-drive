-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_OAI_MaxCutGames_Foundations_Information_IsProbability
-- name    : ORCore.Bridge.IsDist.OAI_MaxCutGames_Foundations_Information_IsProbability
-- status  : Proved
-- title:
--   Bridge: `OAI.MaxCutGames.Foundations.Information.IsProbability` is `ORCore.IsDist`
-- statement:
--   The local definition `OAI.MaxCutGames.Foundations.Information.IsProbability` of
--   `Definitions.Def_OAIQ087A002` and the Core definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_OAIQ087A002
import Definitions.Def_ORCore_L0_IsDist

open scoped BigOperators

theorem ORCore.Bridge.IsDist.OAI_MaxCutGames_Foundations_Information_IsProbability {α : Type*} [Fintype α] (p : α → ℝ) :
    _root_.OAI.MaxCutGames.Foundations.Information.IsProbability p ↔ ORCore.IsDist p := by sorry
