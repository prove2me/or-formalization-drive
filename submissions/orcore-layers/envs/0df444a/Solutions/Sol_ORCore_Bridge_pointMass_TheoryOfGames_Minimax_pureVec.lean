-- Prove2me | solution 1 for ORCore.Bridge.pointMass.TheoryOfGames_Minimax_pureVec

import Mathlib
import Definitions.Def_TheoryOfGames_Minimax_MixedStrategy
import Definitions.Def_ORCore_L0_pointMass

theorem solution {β : ℕ} (τ : Fin β) :
    _root_.TheoryOfGames.Minimax.pureVec τ = ORCore.pointMass τ :=
  rfl
