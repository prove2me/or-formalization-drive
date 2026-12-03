-- Graph-refinement submission | Definitions.Def_ORCore_Smooth
-- name    : ORCore_Smooth
-- status  : Definition
-- title:
--   L-smooth functions
-- statement:
--   A function $f$ on a real Hilbert space is $L$-smooth when it is differentiable and its gradient is
--   $L$-Lipschitz: $\|\nabla f(x) - \nabla f(y)\| \le L \|x - y\|$.

import Mathlib

namespace ORCore

/-- `f` is differentiable with an `L`-Lipschitz gradient. -/
def IsLSmooth {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    (L : ℝ) (f : E → ℝ) : Prop :=
  Differentiable ℝ f ∧ ∀ x y : E, ‖gradient f x - gradient f y‖ ≤ L * ‖x - y‖

end ORCore
