-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsCocoercive
-- name    : ORCore_L0_IsCocoercive
-- status  : Definition
-- title:
--   IsCocoercive: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsCocoercive`. Text taken from
--   `ThreeOpSplitting.Convergence.IsCocoercive` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsCocoercive`). -/
def IsCocoercive {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (β : ℝ) (C : H → H) : Prop :=
  ∀ x y : H, β * ‖C x - C y‖ ^ 2 ≤ ⟪C x - C y, x - y⟫_ℝ

end

end ORCore
