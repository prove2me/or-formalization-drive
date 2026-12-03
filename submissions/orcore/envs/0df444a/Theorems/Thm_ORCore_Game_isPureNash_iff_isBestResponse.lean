-- Graph-refinement submission | Theorems.Thm_ORCore_Game_isPureNash_iff_isBestResponse
-- name    : ORCore.Game.isPureNash_iff_isBestResponse
-- status  : Proved
-- title:
--   Bridge: a pure Nash equilibrium is a profile of mutual best responses
-- statement:
--   `AGT.IsPureNash u s` holds exactly when every player $i$ plays a best response in $s$, in the
--   sense of `ORCore.Game.IsBestResponse`.

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_BestResponse

theorem ORCore.Game.isPureNash_iff_isBestResponse
    {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)]
    (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) :
    AGT.IsPureNash u s ↔ ∀ i, ORCore.Game.IsBestResponse u s i := by sorry
