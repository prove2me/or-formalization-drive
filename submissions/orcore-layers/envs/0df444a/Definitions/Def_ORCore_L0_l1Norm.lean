-- Graph-refinement submission | Definitions.Def_ORCore_L0_l1Norm
-- name    : ORCore_L0_l1Norm
-- status  : Definition
-- title:
--   l1Norm: the shared form of 27 local definitions (27 files, 35 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 27 definitions of the base
--   snapshot, written in 27 definition files under names such as `l1`, `l1Norm`, `l1norm`, `norm1`.
--   Text taken from `LagrangeRank.Debias.l1Norm` in `Definitions.Def_LagrangeRank_Debias_Setting`.

import Mathlib

open MeasureTheory Matrix

namespace ORCore

noncomputable section

/-- Shared form of 27 local definitions (`l1`, `l1Norm`, `l1norm`, `norm1`). -/
def l1Norm {ι : Type*} [Fintype ι] (v : ι → ℝ) : ℝ := ∑ i, |v i|

end

end ORCore
