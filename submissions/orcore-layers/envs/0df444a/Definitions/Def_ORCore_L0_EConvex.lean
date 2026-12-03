-- Graph-refinement submission | Definitions.Def_ORCore_L0_EConvex
-- name    : ORCore_L0_EConvex
-- status  : Definition
-- title:
--   EConvex: the shared form of 9 local definitions (9 files, 14 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 9 definitions of the base
--   snapshot, written in 9 definition files under names such as `EConvex`, `ConvexEpi`, `ConvexFn`,
--   `EpiConvex`. Text taken from `DualityStability.WeakDuality.EpigraphConvex` in
--   `Definitions.Def_DualityStability_WeakDuality_ConvexFunctions`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 9 local definitions (`EConvex`, `ConvexEpi`, `ConvexFn`, `EpiConvex`). -/
def EConvex {E : Type*} [AddCommGroup E] [Module ℝ E] (f : E → EReal) : Prop :=
  Convex ℝ {p : E × ℝ | f p.1 ≤ (p.2 : EReal)}

end

end ORCore
