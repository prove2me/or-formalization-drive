-- Prove2me | solution 1 for ORCore.Game.isPureNash_iff_isBestResponse

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_BestResponse

theorem solution
    {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)]
    (u : ι → (∀ i, S i) → ℝ) (s : ∀ i, S i) :
    AGT.IsPureNash u s ↔ ∀ i, ORCore.Game.IsBestResponse u s i := by
  exact Iff.rfl
