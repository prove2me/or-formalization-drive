-- Graph-refinement submission | Definitions.Def_ORCore_Bregman
-- name    : ORCore_Bregman
-- status  : Definition
-- title:
--   Bregman divergence
-- statement:
--   For a differentiable $h$ on a real Hilbert space, $D_h(x, y) = h(x) - h(y) - \langle \nabla h(y),
--   x - y \rangle$.

import Mathlib

open scoped RealInnerProductSpace

namespace ORCore

/-- The Bregman divergence of `h` from `y` to `x`. -/
noncomputable def bregman {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] (h : E → ℝ) (x y : E) : ℝ :=
  h x - h y - ⟪gradient h y, x - y⟫

end ORCore
