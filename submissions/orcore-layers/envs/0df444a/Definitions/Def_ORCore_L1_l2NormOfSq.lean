-- Graph-refinement submission | Definitions.Def_ORCore_L1_l2NormOfSq
-- name    : ORCore_L1_l2NormOfSq
-- status  : Definition
-- title:
--   l2NormOfSq: the shared form of 3 local definitions (3 files, 10 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `l2Norm`, `euclNorm`, `vectorNorm`.
--   Text taken from `ReflectedBSDE.Existence.euclNorm` in
--   `Definitions.Def_ReflectedBSDE_Existence_Setting`.

import Mathlib
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`l2Norm`, `euclNorm`, `vectorNorm`). -/
def l2NormOfSq {d : ℕ} (z : Fin d → ℝ) : ℝ := Real.sqrt (ORCore.sqNorm z)

end

end ORCore
