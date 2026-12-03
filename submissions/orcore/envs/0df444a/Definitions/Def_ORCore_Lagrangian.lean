-- Graph-refinement submission | Definitions.Def_ORCore_Lagrangian
-- name    : ORCore_Lagrangian
-- status  : Definition
-- title:
--   Lagrangian, saddle points and KKT points of an inequality-constrained program
-- statement:
--   For $\min f(x)$ subject to $g_i(x) \le 0$: the Lagrangian $L(x,\lambda) = f(x) + \sum_i \lambda_i
--   g_i(x)$; a saddle point $(x,\lambda)$ with $\lambda \ge 0$ maximizes $L(x,\cdot)$ over $\mu \ge 0$
--   and minimizes $L(\cdot,\lambda)$; a KKT point is primal feasible, dual feasible, complementary and
--   stationary.

import Mathlib

namespace ORCore.NLP

variable {α ι : Type*} [Fintype ι]

/-- The feasible set `{x | ∀ i, g i x ≤ 0}`. -/
def feasibleSet (g : ι → α → ℝ) : Set α := {x | ∀ i, g i x ≤ 0}

/-- The Lagrangian `f x + ∑ i, lam i * g i x`. -/
def lagrangian (f : α → ℝ) (g : ι → α → ℝ) (x : α) (lam : ι → ℝ) : ℝ :=
  f x + ∑ i, lam i * g i x

/-- `(x, lam)` is a saddle point of the Lagrangian over `lam ≥ 0`. -/
def IsSaddlePoint (f : α → ℝ) (g : ι → α → ℝ) (x : α) (lam : ι → ℝ) : Prop :=
  (∀ i, 0 ≤ lam i) ∧
    (∀ mu : ι → ℝ, (∀ i, 0 ≤ mu i) → lagrangian f g x mu ≤ lagrangian f g x lam) ∧
    ∀ y, lagrangian f g x lam ≤ lagrangian f g y lam

/-- `(x, lam)` satisfies the Karush-Kuhn-Tucker conditions. -/
def IsKKTPoint {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (f : E → ℝ) (g : ι → E → ℝ) (x : E) (lam : ι → ℝ) : Prop :=
  (∀ i, g i x ≤ 0) ∧ (∀ i, 0 ≤ lam i) ∧ (∀ i, lam i * g i x = 0) ∧
    gradient f x + ∑ i, lam i • gradient (g i) x = 0

end ORCore.NLP
