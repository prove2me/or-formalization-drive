-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsNearestPoint
-- name    : ORCore_L0_IsNearestPoint
-- status  : Definition
-- title:
--   IsNearestPoint: the shared form of 5 local definitions (5 files, 10 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 5 definitions of the base
--   snapshot, written in 5 definition files under names such as `IsProj`, `IsNearestPoint`,
--   `IsProjection`. Text taken from `UnderstandingML.IsProjection` in
--   `Definitions.Def_UnderstandingML_SGD`.

import Mathlib
import Definitions.Def_UnderstandingML_Linear

open MeasureTheory
open scoped InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 5 local definitions (`IsProj`, `IsNearestPoint`, `IsProjection`). -/
def IsNearestPoint {d : ℕ} (H : Set (_root_.UnderstandingML.Vec d)) (w v : _root_.UnderstandingML.Vec d) : Prop :=
  v ∈ H ∧ ∀ x ∈ H, ‖v - w‖ ≤ ‖x - w‖

end

end ORCore
