-- Graph-refinement submission | Definitions.Def_ORCore_L0_normSqPoly
-- name    : ORCore_L0_normSqPoly
-- status  : Definition
-- title:
--   normSqPoly: the shared form of 2 local definitions (2 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `normSqPoly`, `radiusPolynomial`. Text
--   taken from `ConvexNotSOS.Octonion.normSqPoly` in `Definitions.Def_ConvexNotSOS_Octonion_Forms`.

import Mathlib

open MvPolynomial

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`normSqPoly`, `radiusPolynomial`). -/
def normSqPoly (σ : Type*) [Fintype σ] : MvPolynomial σ ℝ :=
  ∑ i : σ, MvPolynomial.X i ^ 2

end

end ORCore
