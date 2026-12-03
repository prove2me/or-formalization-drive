-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsResolvent
-- name    : ORCore_L0_IsResolvent
-- status  : Definition
-- title:
--   IsResolvent: the shared form of 2 local definitions (2 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsResolvent`. Text taken from
--   `ThreeOpSplitting.Convergence.IsResolvent` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators`.

import Mathlib

open InnerProductSpace

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsResolvent`). -/
def IsResolvent {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (γ : ℝ) (A : H → Set H) (J : H → H) : Prop :=
  ∀ x : H, γ⁻¹ • (x - J x) ∈ A (J x)

end

end ORCore
