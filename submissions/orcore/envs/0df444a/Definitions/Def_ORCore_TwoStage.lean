-- Graph-refinement submission | Definitions.Def_ORCore_TwoStage
-- name    : ORCore_TwoStage
-- status  : Definition
-- title:
--   Recourse function of a two-stage stochastic linear program
-- statement:
--   For the second-stage problem $Q(x,\xi) = \min\{q^\top y : Wy = h - Tx,\ y \ge 0\}$ with scenario
--   $\xi = (q, h, T)$ and recourse matrix $W$, and finitely many scenarios with probabilities $p_k$:
--   the expected recourse is $\sum_k p_k Q(x, \xi_k)$ and the two-stage objective is $c^\top x$ plus
--   the expected recourse. Values are in the extended reals, as `LinearOptimization.lpValue`.

import Mathlib
import Definitions.Def_Polyhedron

open Matrix

namespace ORCore.TwoStage

variable {m n₁ n₂ K : ℕ}

/-- The second-stage value `min {q'y | W y = h - T x, y ≥ 0}`. -/
noncomputable def recourse (W : Matrix (Fin m) (Fin n₂) ℝ) (T : Matrix (Fin m) (Fin n₁) ℝ)
    (h : Fin m → ℝ) (q : Fin n₂ → ℝ) (x : Fin n₁ → ℝ) : EReal :=
  LinearOptimization.lpValue q (LinearOptimization.stdPolyhedron W (h - T *ᵥ x))

/-- The expected recourse over `K` scenarios with probabilities `p`. -/
noncomputable def expRecourse (W : Matrix (Fin m) (Fin n₂) ℝ) (p : Fin K → ℝ)
    (T : Fin K → Matrix (Fin m) (Fin n₁) ℝ) (h : Fin K → Fin m → ℝ) (q : Fin K → Fin n₂ → ℝ)
    (x : Fin n₁ → ℝ) : EReal :=
  ∑ k, ((p k : ℝ) : EReal) * recourse W (T k) (h k) (q k) x

/-- The two-stage objective `c'x + E[Q(x, ξ)]`. -/
noncomputable def objective (c : Fin n₁ → ℝ) (W : Matrix (Fin m) (Fin n₂) ℝ) (p : Fin K → ℝ)
    (T : Fin K → Matrix (Fin m) (Fin n₁) ℝ) (h : Fin K → Fin m → ℝ) (q : Fin K → Fin n₂ → ℝ)
    (x : Fin n₁ → ℝ) : EReal :=
  ((c ⬝ᵥ x : ℝ) : EReal) + expRecourse W p T h q x

end ORCore.TwoStage
