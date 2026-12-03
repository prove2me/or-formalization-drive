-- Prove2me | solution 1 for ORCore.Bridge.DetailedBalance.MarkovChain_IsReversible

import Mathlib
import Definitions.Def_MarkovChain
import Definitions.Def_ORCore_L0_DetailedBalance

open Finset Matrix

theorem solution {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n ℝ) (π : n → ℝ) :
    _root_.MarkovChain.IsReversible M π ↔ ORCore.DetailedBalance π M :=
  Iff.rfl
