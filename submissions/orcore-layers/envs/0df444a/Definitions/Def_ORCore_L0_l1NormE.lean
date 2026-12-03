-- Graph-refinement submission | Definitions.Def_ORCore_L0_l1NormE
-- name    : ORCore_L0_l1NormE
-- status  : Definition
-- title:
--   l1NormE: the shared form of 10 local definitions (10 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 10 definitions of the base
--   snapshot, written in 10 definition files under names such as `l1`, `l1norm`, `l1Norm`. Text taken
--   from `BoydADMM.Prox.l1Norm` in `Definitions.Def_BoydADMM_Prox_Basic`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 10 local definitions (`l1`, `l1norm`, `l1Norm`). -/
def l1NormE {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) : ℝ := ∑ i, |x i|

end

end ORCore
