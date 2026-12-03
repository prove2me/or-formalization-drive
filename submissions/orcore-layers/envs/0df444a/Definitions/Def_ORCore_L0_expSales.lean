-- Graph-refinement submission | Definitions.Def_ORCore_L0_expSales
-- name    : ORCore_L0_expSales
-- status  : Definition
-- title:
--   expSales: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `expSales`. Text taken from
--   `SupplyChainTheory.expSales` in `Definitions.Def_SupplyChainTheory_contracts`.

import Mathlib

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`expSales`). -/
def expSales (D : Measure ℝ) (Q : ℝ) : ℝ := ∫ d, min Q d ∂D

end

end ORCore
