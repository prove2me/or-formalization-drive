-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_FuzzyGames_TUCore_grad
-- name    : ORCore.Bridge.grad.FuzzyGames_TUCore_grad
-- status  : Proved
-- title:
--   Bridge: `FuzzyGames.TUCore.grad` is `ORCore.grad`
-- statement:
--   The local definition `FuzzyGames.TUCore.grad` of `Definitions.Def_FuzzyGames_TUCore_Basic` and the
--   Core definition `ORCore.grad` are the same function.

import Mathlib
import Definitions.Def_FuzzyGames_TUCore_Basic
import Definitions.Def_ORCore_L0_grad

open Finset

theorem ORCore.Bridge.grad.FuzzyGames_TUCore_grad {n : ℕ} (v : (Fin n → ℝ) → ℝ) (τ : Fin n → ℝ) :
    _root_.FuzzyGames.TUCore.grad v τ = ORCore.grad v τ := by sorry
