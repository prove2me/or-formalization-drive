-- Graph-refinement submission | Definitions.Def_ORCore_L0_sqNorm
-- name    : ORCore_L0_sqNorm
-- status  : Definition
-- title:
--   sqNorm: the shared form of 12 local definitions (12 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 12 definitions of the base
--   snapshot, written in 12 definition files under names such as `sqNorm`, `l2NormSq`, `sqNorm2`,
--   `euclSq`. Text taken from `RegMCBSDE.Simulation.sqn` in
--   `Definitions.Def_RegMCBSDE_Simulation_Setting`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 12 local definitions (`sqNorm`, `l2NormSq`, `sqNorm2`, `euclSq`). -/
def sqNorm {ι : Type*} [Fintype ι] (x : ι → ℝ) : ℝ := ∑ i, x i ^ 2

end

end ORCore
