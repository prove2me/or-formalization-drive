-- Prove2me | solution 1 for ORCore.Bridge.productWeight.DecompGames_Duplication_productMeasure

import Mathlib
import Definitions.Def_DecompGames_Duplication_Games
import Definitions.Def_ORCore_L0_productWeight

open Finset

theorem solution {ι : Type} [Fintype ι] [DecidableEq ι] {S : ι → Type} [∀ i, Fintype (S i)] [∀ i, DecidableEq (S i)] (μ : ∀ i, S i → ℝ) (s : ∀ i, S i) :
    _root_.DecompGames.Duplication.productMeasure μ s = ORCore.productWeight μ s :=
  rfl
