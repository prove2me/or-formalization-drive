-- Graph-refinement submission | Definitions.Def_ORCore_L1_IsMaximalMonotone
-- name    : ORCore_L1_IsMaximalMonotone
-- status  : Definition
-- title:
--   IsMaximalMonotone: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsMaximalMonotone`. Text taken from
--   `ThreeOpSplitting.Convergence.IsMaximalMonotone` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib
import Definitions.Def_ORCore_L0_IsMonotoneOp

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsMaximalMonotone`). -/
def IsMaximalMonotone {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) : Prop :=
  ORCore.IsMonotoneOp A ∧ ∀ A' : H → Set H, ORCore.IsMonotoneOp A' → (∀ x, A x ⊆ A' x) → A' = A

end

end ORCore
