-- Prove2me | solution 1 for ORCore.isStochastic_iff_mem_rowStochastic

import Mathlib
import Definitions.Def_ORCore_L0_IsStochastic

theorem solution
    {α : Type*} [Fintype α] [DecidableEq α] (P : α → α → ℝ) :
    ORCore.IsStochastic P ↔ Matrix.of P ∈ Matrix.rowStochastic ℝ α :=
  Matrix.mem_rowStochastic_iff_sum.symm
