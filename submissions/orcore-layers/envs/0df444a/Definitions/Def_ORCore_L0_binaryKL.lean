-- Graph-refinement submission | Definitions.Def_ORCore_L0_binaryKL
-- name    : ORCore_L0_binaryKL
-- status  : Definition
-- title:
--   binaryKL: the shared form of 5 local definitions (5 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 5 definitions of the base
--   snapshot, written in 5 definition files under names such as `binaryKL`, `klBer`, `klBern`, `kl`.
--   Text taken from `RegretBandits.Stochastic.klBern` in
--   `Definitions.Def_RegretBandits_Stochastic_klBernoulli`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 5 local definitions (`binaryKL`, `klBer`, `klBern`, `kl`). -/
def binaryKL (p q : ℝ) : ℝ :=
  p * Real.log (p / q) + (1 - p) * Real.log ((1 - p) / (1 - q))

end

end ORCore
