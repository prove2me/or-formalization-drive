-- Graph-refinement submission | Definitions.Def_ORCore_L0_mean
-- name    : ORCore_L0_mean
-- status  : Definition
-- title:
--   mean: the shared form of 18 local definitions (18 files, 20 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 18 definitions of the base
--   snapshot, written in 18 definition files under names such as `mean`, `meanDemand`, `meanOf`,
--   `claimMean`. Text taken from `SupplyChainTheory.meanDemand` in
--   `Definitions.Def_SupplyChainTheory_contracts`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 18 local definitions (`mean`, `meanDemand`, `meanOf`, `claimMean`). -/
def mean (D : Measure ℝ) : ℝ := ∫ d, d ∂D

end

end ORCore
