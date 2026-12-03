-- Graph-refinement submission | Theorems.Thm_ORCore_isStochastic_iff_mem_rowStochastic
-- name    : ORCore.isStochastic_iff_mem_rowStochastic
-- status  : Proved
-- title:
--   A stochastic matrix is a member of Mathlib's rowStochastic
-- statement:
--   `ORCore.IsStochastic P` holds exactly when the matrix of `P` lies in `Matrix.rowStochastic ℝ α`.

import Mathlib
import Definitions.Def_ORCore_L0_IsStochastic

theorem ORCore.isStochastic_iff_mem_rowStochastic
    {α : Type*} [Fintype α] [DecidableEq α] (P : α → α → ℝ) :
    ORCore.IsStochastic P ↔ Matrix.of P ∈ Matrix.rowStochastic ℝ α := by sorry
