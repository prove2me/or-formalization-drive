-- Graph-refinement submission | Definitions.Def_ORCore_L0_productWeight
-- name    : ORCore_L0_productWeight
-- status  : Definition
-- title:
--   productWeight: the shared form of 3 local definitions (3 files, 26 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `productMeasure`, `productWeight`,
--   `profileProb`. Text taken from `OAI.KServer.PartitionProbabilities.productWeight` in
--   `Definitions.Def_OAIQ17Ks000`.

import Mathlib

open scoped BigOperators
open Finset

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`productMeasure`, `productWeight`, `profileProb`). -/
def productWeight {I : Type*} [Fintype I] {Ω : I → Type*} (w : ∀ i, Ω i → ℝ) (o : ∀ i, Ω i) : ℝ := ∏ i, w i (o i)

end

end ORCore
