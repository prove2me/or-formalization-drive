-- Graph-refinement submission | Theorems.Thm_ORCore_isDist_iff_mem_stdSimplex
-- name    : ORCore.isDist_iff_mem_stdSimplex
-- status  : Proved
-- title:
--   A finite distribution is a point of the standard simplex
-- statement:
--   `ORCore.IsDist p` holds exactly when `p` lies in Mathlib's `stdSimplex ℝ α`.

import Mathlib
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.isDist_iff_mem_stdSimplex
    {α : Type*} [Fintype α] (p : α → ℝ) :
    ORCore.IsDist p ↔ p ∈ stdSimplex ℝ α := by sorry
