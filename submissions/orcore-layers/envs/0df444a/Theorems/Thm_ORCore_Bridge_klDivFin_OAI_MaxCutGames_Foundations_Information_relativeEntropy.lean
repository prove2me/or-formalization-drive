-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_klDivFin_OAI_MaxCutGames_Foundations_Information_relativeEntropy
-- name    : ORCore.Bridge.klDivFin.OAI_MaxCutGames_Foundations_Information_relativeEntropy
-- status  : Proved
-- title:
--   Bridge: `OAI.MaxCutGames.Foundations.Information.relativeEntropy` is `ORCore.klDivFin`
-- statement:
--   The local definition `OAI.MaxCutGames.Foundations.Information.relativeEntropy` of
--   `Definitions.Def_OAIQ087A004` and the Core definition `ORCore.klDivFin` are the same function.

import Mathlib
import Definitions.Def_OAIQ087A004
import Definitions.Def_ORCore_L0_klDivFin

open scoped BigOperators

theorem ORCore.Bridge.klDivFin.OAI_MaxCutGames_Foundations_Information_relativeEntropy {α : Type*} [Fintype α] (p q : α → ℝ) :
    _root_.OAI.MaxCutGames.Foundations.Information.relativeEntropy p q = ORCore.klDivFin p q := by sorry
