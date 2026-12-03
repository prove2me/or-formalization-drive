-- Graph-refinement submission | Definitions.Def_ORCore_L0_itoStepSum
-- name    : ORCore_L0_itoStepSum
-- status  : Definition
-- title:
--   itoStepSum: the shared form of 2 local definitions (2 files, 34 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `itoStepSum`. Text taken from
--   `EthierKurtz.itoStepSum` in `Definitions.Def_EthierKurtz_itoStepSum`.

import Mathlib

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`itoStepSum`). -/
def itoStepSum {Ω : Type*} (W : NNReal → Ω → ℝ) (t : NNReal) (n : ℕ) (a : ℕ → Ω → ℝ) (ω : Ω) : ℝ :=
  ∑ k ∈ Finset.range (2 ^ n), a k ω *
    (W (((k : NNReal) + 1) * t / (2 : NNReal) ^ n) ω -
      W ((k : NNReal) * t / (2 : NNReal) ^ n) ω)

end

end ORCore
