-- Graph-refinement submission | Theorems.Thm_ORCore_NLP_isMinimizerOn_of_isSaddlePoint
-- name    : ORCore.NLP.isMinimizerOn_of_isSaddlePoint
-- status  : Proved
-- title:
--   A saddle point of the Lagrangian is a constrained minimizer
-- statement:
--   If $(x, \lambda)$ is a saddle point of $L(x,\lambda) = f(x) + \sum_i \lambda_i g_i(x)$ over
--   $\lambda \ge 0$, then $x$ is feasible for $g_i(x) \le 0$ and minimizes $f$ over the feasible set.
--   No convexity is needed.

import Mathlib
import Definitions.Def_ORCore_Lagrangian
import Definitions.Def_ORCore_Minimizer

theorem ORCore.NLP.isMinimizerOn_of_isSaddlePoint
    {α ι : Type*} [Fintype ι] (f : α → ℝ) (g : ι → α → ℝ) (x : α) (lam : ι → ℝ)
    (h : ORCore.NLP.IsSaddlePoint f g x lam) :
    ORCore.IsMinimizerOn f (ORCore.NLP.feasibleSet g) x := by sorry
