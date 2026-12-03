-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.OAI_MaxCutGames_Foundations_Information_relativeEntropy

import Mathlib
import Definitions.Def_OAIQ087A004
import Definitions.Def_ORCore_L0_klDivFin

open scoped BigOperators

theorem solution {α : Type*} [Fintype α] (p q : α → ℝ) :
    _root_.OAI.MaxCutGames.Foundations.Information.relativeEntropy p q = ORCore.klDivFin p q :=
  rfl
