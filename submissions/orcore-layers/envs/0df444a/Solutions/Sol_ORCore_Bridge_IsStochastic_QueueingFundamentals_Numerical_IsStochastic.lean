-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.QueueingFundamentals_Numerical_IsStochastic

import Mathlib
import Definitions.Def_QueueingFundamentals_Numerical_Uniformization
import Definitions.Def_ORCore_L0_IsStochastic

open Matrix

theorem solution {N : ℕ} (P : Matrix (Fin (N + 1)) (Fin (N + 1)) ℝ) :
    _root_.QueueingFundamentals.Numerical.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
