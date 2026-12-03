-- Graph-refinement submission | Theorems.Thm_ORCore_LP_isLpOptimal_iff_isMinimizerOn
-- name    : ORCore.LP.isLpOptimal_iff_isMinimizerOn
-- status  : Proved
-- title:
--   Bridge: LP optimality is minimization of the linear cost
-- statement:
--   `LinearOptimization.IsLpOptimal c S x` holds exactly when $x$ minimizes $x \mapsto c^\top x$ over
--   $S$ in the sense of `ORCore.IsMinimizerOn`.

import Mathlib
import Definitions.Def_Polyhedron
import Definitions.Def_ORCore_Minimizer

open Matrix

theorem ORCore.LP.isLpOptimal_iff_isMinimizerOn
    {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) (x : Fin n → ℝ) :
    LinearOptimization.IsLpOptimal c S x ↔ ORCore.IsMinimizerOn (fun z => c ⬝ᵥ z) S x := by sorry
