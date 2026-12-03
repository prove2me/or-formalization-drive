-- Prove2me | solution 1 for ORCore.Bridge.total.WeightedMajority_Shifting_totalWeight

import Mathlib
import Definitions.Def_WeightedMajority_Shifting_WML
import Definitions.Def_ORCore_L0_total

open Finset

theorem solution {n : ℕ} (w : Fin n → ℝ) :
    _root_.WeightedMajority.Shifting.totalWeight w = ORCore.total w :=
  rfl
