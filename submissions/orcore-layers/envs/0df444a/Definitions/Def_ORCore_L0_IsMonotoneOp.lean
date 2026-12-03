-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsMonotoneOp
-- name    : ORCore_L0_IsMonotoneOp
-- status  : Definition
-- title:
--   IsMonotoneOp: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsMonotoneOp`. Text taken from
--   `ThreeOpSplitting.Convergence.IsMonotoneOp` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsMonotoneOp`). -/
def IsMonotoneOp {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) : Prop :=
  ∀ x y u v : H, u ∈ A x → v ∈ A y → 0 ≤ ⟪x - y, u - v⟫_ℝ

end

end ORCore
