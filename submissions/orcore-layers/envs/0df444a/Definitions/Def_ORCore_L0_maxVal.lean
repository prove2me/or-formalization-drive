-- Graph-refinement submission | Definitions.Def_ORCore_L0_maxVal
-- name    : ORCore_L0_maxVal
-- status  : Definition
-- title:
--   maxVal: the shared form of 7 local definitions (7 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 7 definitions of the base
--   snapshot, written in 7 definition files under names such as `maxArm`, `ymax`, `actMax`, `vmax`.
--   Text taken from `RobinsonFP.Convergence.vmax` in
--   `Definitions.Def_RobinsonFP_Convergence_VectorSystem`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 7 local definitions (`maxArm`, `ymax`, `actMax`, `vmax`). -/
def maxVal {ι : Type*} [Fintype ι] [Nonempty ι] (w : ι → ℝ) : ℝ := Finset.univ.sup' Finset.univ_nonempty w

end

end ORCore
