-- Prove2me | solution 1 for ORCore.Bridge.DetailedBalance.MarkovMixing_DetailedBalance

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_DetailedBalance

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ) :
    _root_.MarkovMixing.DetailedBalance P π ↔ ORCore.DetailedBalance π P :=
  Iff.rfl
