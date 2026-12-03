-- Graph-refinement submission | Definitions.Def_ORCore_LP_StandardForm
-- name    : ORCore_LP_StandardForm
-- status  : Definition
-- title:
--   Standard-form linear program and its dual
-- statement:
--   The primal $\min\{c^\top x : Ax = b,\ x \ge 0\}$ and its dual $\max\{b^\top y : A^\top y \le c\}$.
--   Primal feasibility is membership in `LinearOptimization.stdPolyhedron`, the polyhedron definition
--   that the largest number of works already build on.

import Mathlib
import Definitions.Def_Polyhedron

open Matrix

namespace ORCore.LP

variable {m n : ℕ}

/-- `x` is feasible for `min c'x s.t. Ax = b, x ≥ 0`. -/
def PrimalFeasible (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (x : Fin n → ℝ) : Prop :=
  x ∈ LinearOptimization.stdPolyhedron A b

/-- `y` is feasible for the dual `max b'y s.t. A'y ≤ c`. -/
def DualFeasible (A : Matrix (Fin m) (Fin n) ℝ) (c : Fin n → ℝ) (y : Fin m → ℝ) : Prop :=
  Aᵀ *ᵥ y ≤ c

/-- `x` is an optimal solution of the primal. -/
def IsPrimalOptimal (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (x : Fin n → ℝ) : Prop :=
  LinearOptimization.IsLpOptimal c (LinearOptimization.stdPolyhedron A b) x

/-- `y` is an optimal solution of the dual. -/
def IsDualOptimal (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (c : Fin n → ℝ)
    (y : Fin m → ℝ) : Prop :=
  DualFeasible A c y ∧ ∀ z, DualFeasible A c z → b ⬝ᵥ z ≤ b ⬝ᵥ y

end ORCore.LP
