-- Prove2me | solution 1 for ORCore.isDist_iff_mem_stdSimplex

import Mathlib
import Definitions.Def_ORCore_L0_IsDist

theorem solution
    {α : Type*} [Fintype α] (p : α → ℝ) :
    ORCore.IsDist p ↔ p ∈ stdSimplex ℝ α :=
  Iff.rfl
