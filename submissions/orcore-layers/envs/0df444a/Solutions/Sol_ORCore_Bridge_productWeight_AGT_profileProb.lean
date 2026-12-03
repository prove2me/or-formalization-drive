-- Prove2me | solution 1 for ORCore.Bridge.productWeight.AGT_profileProb

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L0_productWeight

open Finset

theorem solution {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)] (σ : ∀ i, S i → ℝ) (s : ∀ i, S i) :
    _root_.AGT.profileProb σ s = ORCore.productWeight σ s :=
  rfl
