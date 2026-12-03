-- Prove2me | solution 1 for ORCore.Bridge.IsMixed.AGT_IsMixedProfile

import Mathlib
import Definitions.Def_agt_games
import Definitions.Def_ORCore_L1_IsMixed

open Finset

theorem solution {ι : Type*} [Fintype ι] [DecidableEq ι] {S : ι → Type*} [∀ i, Fintype (S i)] (σ : ∀ i, S i → ℝ) :
    _root_.AGT.IsMixedProfile σ ↔ ORCore.IsMixed σ :=
  Iff.rfl
