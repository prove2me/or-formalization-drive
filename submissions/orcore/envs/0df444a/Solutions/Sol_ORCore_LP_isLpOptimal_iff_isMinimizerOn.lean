-- Prove2me | solution 1 for ORCore.LP.isLpOptimal_iff_isMinimizerOn

import Mathlib
import Definitions.Def_Polyhedron
import Definitions.Def_ORCore_Minimizer

open Matrix

theorem solution
    {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) (x : Fin n → ℝ) :
    LinearOptimization.IsLpOptimal c S x ↔ ORCore.IsMinimizerOn (fun z => c ⬝ᵥ z) S x := by
  exact Iff.rfl
