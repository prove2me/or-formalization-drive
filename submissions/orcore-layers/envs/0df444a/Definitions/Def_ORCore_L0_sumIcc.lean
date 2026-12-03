-- Graph-refinement submission | Definitions.Def_ORCore_L0_sumIcc
-- name    : ORCore_L0_sumIcc
-- status  : Definition
-- title:
--   sumIcc: the shared form of 10 local definitions (10 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 10 definitions of the base
--   snapshot, written in 10 definition files under names such as `partialSum`, `A`, `sigma`,
--   `ackAttemptRate`. Text taken from `BellWilliams2001.ThresholdPolicy.partialSum` in
--   `Definitions.Def_BellWilliams2001_ThresholdPolicy_Paths`.

import Mathlib

open MeasureTheory Filter Topology
open scoped ENNReal

namespace ORCore

noncomputable section

/-- Shared form of 10 local definitions (`partialSum`, `A`, `sigma`, `ackAttemptRate`). -/
def sumIcc (x : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.Icc 1 n, x i

end

end ORCore
