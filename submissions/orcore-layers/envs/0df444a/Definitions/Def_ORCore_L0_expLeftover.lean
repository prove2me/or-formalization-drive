-- Graph-refinement submission | Definitions.Def_ORCore_L0_expLeftover
-- name    : ORCore_L0_expLeftover
-- status  : Definition
-- title:
--   expLeftover: the shared form of 3 local definitions (3 files, 9 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 3 definitions of the base
--   snapshot, written in 3 definition files under names such as `expLeftover`, `spareMean`. Text taken
--   from `SupplyChainTheory.expLeftover` in `Definitions.Def_SupplyChainTheory_contracts`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 3 local definitions (`expLeftover`, `spareMean`). -/
def expLeftover (D : Measure ℝ) (Q : ℝ) : ℝ := ∫ d, max (Q - d) 0 ∂D

end

end ORCore
