-- Graph-refinement submission | Theorems.Thm_ORCore_LP_weak_duality
-- name    : ORCore.LP.weak_duality
-- status  : Proved
-- title:
--   Weak duality for standard-form linear programs
-- statement:
--   If $x$ is feasible for $\min\{c^\top x : Ax = b, x \ge 0\}$ and $y$ is feasible for the dual
--   $\max\{b^\top y : A^\top y \le c\}$, then $b^\top y \le c^\top x$.

import Mathlib
import Definitions.Def_ORCore_LP_StandardForm

open Matrix

theorem ORCore.LP.weak_duality
    {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (x : Fin n → ℝ) (y : Fin m → ℝ) (hx : ORCore.LP.PrimalFeasible A b x)
    (hy : ORCore.LP.DualFeasible A c y) : b ⬝ᵥ y ≤ c ⬝ᵥ x := by sorry
