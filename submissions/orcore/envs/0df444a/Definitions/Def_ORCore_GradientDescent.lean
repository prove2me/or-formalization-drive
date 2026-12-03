-- Graph-refinement submission | Definitions.Def_ORCore_GradientDescent
-- name    : ORCore_GradientDescent
-- status  : Definition
-- title:
--   Gradient descent and projected gradient descent iterates
-- statement:
--   With step size $\eta$ and a direction oracle $g$ (the gradient, a subgradient or a stochastic
--   gradient): $x_{t+1} = x_t - \eta\, g(x_t)$, and with a projection map $\Pi$: $x_{t+1} = \Pi(x_t -
--   \eta\, g(x_t))$.

import Mathlib

namespace ORCore

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- Gradient descent iterates `x (t+1) = x t - η • g (x t)`. -/
def gdIterates (η : ℝ) (g : E → E) (x₀ : E) : ℕ → E
  | 0 => x₀
  | t + 1 => gdIterates η g x₀ t - η • g (gdIterates η g x₀ t)

/-- Projected gradient descent iterates `x (t+1) = proj (x t - η • g (x t))`. -/
def projGdIterates (proj : E → E) (η : ℝ) (g : E → E) (x₀ : E) : ℕ → E
  | 0 => x₀
  | t + 1 => proj (projGdIterates proj η g x₀ t - η • g (projGdIterates proj η g x₀ t))

end ORCore
