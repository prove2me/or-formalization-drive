-- Graph-refinement submission | Definitions.Def_ORCore_L0_hessian
-- name    : ORCore_L0_hessian
-- status  : Definition
-- title:
--   hessian: the shared form of 5 local definitions (5 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 5 definitions of the base
--   snapshot, written in 5 definition files under names such as `hess`, `hessian`. Text taken from
--   `NonconvexSplitting.Shared.hess` in
--   `Definitions.Def_NonconvexSplitting_Shared_StandingAssumptions`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 5 local definitions (`hess`, `hessian`). -/
def hessian {n : ℕ} (f : EuclideanSpace ℝ (Fin n) → ℝ) (x : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n) :=
  fderiv ℝ (gradient f) x

end

end ORCore
