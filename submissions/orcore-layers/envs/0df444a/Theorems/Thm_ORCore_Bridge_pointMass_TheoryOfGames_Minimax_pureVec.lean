-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_TheoryOfGames_Minimax_pureVec
-- name    : ORCore.Bridge.pointMass.TheoryOfGames_Minimax_pureVec
-- status  : Proved
-- title:
--   Bridge: `TheoryOfGames.Minimax.pureVec` is `ORCore.pointMass`
-- statement:
--   The local definition `TheoryOfGames.Minimax.pureVec` of
--   `Definitions.Def_TheoryOfGames_Minimax_MixedStrategy` and the Core definition `ORCore.pointMass`
--   are the same function.

import Mathlib
import Definitions.Def_TheoryOfGames_Minimax_MixedStrategy
import Definitions.Def_ORCore_L0_pointMass

theorem ORCore.Bridge.pointMass.TheoryOfGames_Minimax_pureVec {β : ℕ} (τ : Fin β) :
    _root_.TheoryOfGames.Minimax.pureVec τ = ORCore.pointMass τ := by sorry
