-- Prove2me | solution 1 for ORCore.Bridge.IsDist.OAI_MaxCutGames_Foundations_Information_IsProbability

import Mathlib
import Definitions.Def_OAIQ087A002
import Definitions.Def_ORCore_L0_IsDist

open scoped BigOperators

theorem solution {α : Type*} [Fintype α] (p : α → ℝ) :
    _root_.OAI.MaxCutGames.Foundations.Information.IsProbability p ↔ ORCore.IsDist p :=
  Iff.rfl
