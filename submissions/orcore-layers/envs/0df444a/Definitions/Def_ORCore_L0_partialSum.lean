-- Graph-refinement submission | Definitions.Def_ORCore_L0_partialSum
-- name    : ORCore_L0_partialSum
-- status  : Definition
-- title:
--   partialSum: the shared form of 12 local definitions (12 files, 17 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 12 definitions of the base
--   snapshot, written in 12 definition files under names such as `partialSum`, `S`, `nTilde`, `Nw`.
--   Text taken from `QueueingFundamentals.Foundations.arrivalTime` in
--   `Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 12 local definitions (`partialSum`, `S`, `nTilde`, `Nw`). -/
def partialSum {Ω : Type*} (T : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) : ℝ :=
  ∑ i ∈ Finset.range n, T i ω

end

end ORCore
