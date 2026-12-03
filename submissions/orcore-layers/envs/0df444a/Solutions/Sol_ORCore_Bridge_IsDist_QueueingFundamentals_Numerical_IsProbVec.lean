-- Prove2me | solution 1 for ORCore.Bridge.IsDist.QueueingFundamentals_Numerical_IsProbVec

import Mathlib
import Definitions.Def_QueueingFundamentals_Numerical_Uniformization
import Definitions.Def_ORCore_L0_IsDist

open Matrix

theorem solution {N : ℕ} (p : Fin (N + 1) → ℝ) :
    _root_.QueueingFundamentals.Numerical.IsProbVec p ↔ ORCore.IsDist p :=
  Iff.rfl
