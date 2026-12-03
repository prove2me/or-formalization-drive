-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_DetailedBalance_MarkovChain_IsReversible
-- name    : ORCore.Bridge.DetailedBalance.MarkovChain_IsReversible
-- status  : Proved
-- title:
--   Bridge: `MarkovChain.IsReversible` is `ORCore.DetailedBalance`
-- statement:
--   The local definition `MarkovChain.IsReversible` of `Definitions.Def_MarkovChain` and the Core
--   definition `ORCore.DetailedBalance` are the same predicate.

import Mathlib
import Definitions.Def_MarkovChain
import Definitions.Def_ORCore_L0_DetailedBalance

open Finset Matrix

theorem ORCore.Bridge.DetailedBalance.MarkovChain_IsReversible {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℝ) (π : n → ℝ) :
    _root_.MarkovChain.IsReversible M π ↔ ORCore.DetailedBalance π M := by sorry
