-- Graph-refinement submission | Definitions.Def_ORCore_L0_avgObjective
-- name    : ORCore_L0_avgObjective
-- status  : Definition
-- title:
--   avgObjective: the shared form of 4 local definitions (4 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 4 definitions of the base
--   snapshot, written in 4 definition files under names such as `objective`, `fbar`, `fAvg`. Text
--   taken from `SAGA.Convex.fAvg` in `Definitions.Def_SAGA_Convex_finiteSum`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 4 local definitions (`objective`, `fbar`, `fAvg`). -/
def avgObjective {d n : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin d) → ℝ) (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (1 / (n : ℝ)) * ∑ i, f i x

end

end ORCore
