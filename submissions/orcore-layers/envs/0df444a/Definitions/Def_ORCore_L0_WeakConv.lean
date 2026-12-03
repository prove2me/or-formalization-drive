-- Graph-refinement submission | Definitions.Def_ORCore_L0_WeakConv
-- name    : ORCore_L0_WeakConv
-- status  : Definition
-- title:
--   WeakConv: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `WeakConv`, `WeakTendsto`. Text taken
--   from `ThreeOpSplitting.Convergence.WeakTendsto` in
--   `Definitions.Def_ThreeOpSplitting_Convergence_WeakConvergence`.

import Mathlib

open InnerProductSpace Filter Topology

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`WeakConv`, `WeakTendsto`). -/
def WeakConv {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (u : ℕ → H) (x : H) : Prop :=
  ∀ y : H, Tendsto (fun k => ⟪u k, y⟫_ℝ) atTop (𝓝 ⟪x, y⟫_ℝ)

end

end ORCore
