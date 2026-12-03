-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsConvexBody
-- name    : ORCore_L0_IsConvexBody
-- status  : Definition
-- title:
--   IsConvexBody: the shared form of 3 local definitions (3 files, 22 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `IsConvexBody`. Text taken from
--   `OAI.PettyProjection.IsConvexBody` in `Definitions.Def_PettyProjectionVolume`.

import Mathlib
import Definitions.Def_PettyProjectionVolume

open Set MeasureTheory
open scoped RealInnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`IsConvexBody`). -/
def IsConvexBody {n : ℕ} (K : Set (_root_.OAI.PettyProjection.Space n)) : Prop :=
  IsCompact K ∧ Convex ℝ K ∧ (interior K).Nonempty

end

end ORCore
