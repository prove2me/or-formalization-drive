-- Graph-refinement submission | Definitions.Def_ORCore_L0_coneGen
-- name    : ORCore_L0_coneGen
-- status  : Definition
-- title:
--   coneGen: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `simplicialCone`, `coneGen`. Text
--   taken from `MatousekLP.Duality.coneGen` in `Definitions.Def_MatousekLP_Duality_Cones`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`simplicialCone`, `coneGen`). -/
def coneGen {m n : ℕ} (a : Fin n → EuclideanSpace ℝ (Fin m)) : Set (EuclideanSpace ℝ (Fin m)) :=
  {x | ∃ t : Fin n → ℝ, (∀ i, 0 ≤ t i) ∧ x = ∑ i, t i • a i}

end

end ORCore
