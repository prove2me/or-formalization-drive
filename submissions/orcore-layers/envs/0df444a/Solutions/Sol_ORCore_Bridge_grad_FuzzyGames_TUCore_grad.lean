-- Prove2me | solution 1 for ORCore.Bridge.grad.FuzzyGames_TUCore_grad

import Mathlib
import Definitions.Def_FuzzyGames_TUCore_Basic
import Definitions.Def_ORCore_L0_grad

open Finset

theorem solution {n : ℕ} (v : (Fin n → ℝ) → ℝ) (τ : Fin n → ℝ) :
    _root_.FuzzyGames.TUCore.grad v τ = ORCore.grad v τ :=
  rfl
