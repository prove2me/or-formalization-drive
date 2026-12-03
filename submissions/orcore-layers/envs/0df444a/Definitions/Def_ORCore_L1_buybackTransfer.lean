-- Graph-refinement submission | Definitions.Def_ORCore_L1_buybackTransfer
-- name    : ORCore_L1_buybackTransfer
-- status  : Definition
-- title:
--   buybackTransfer: the shared form of 2 local definitions (2 files, 8 works)
-- statement:
--   Layer 1 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `buybackTransfer`. Text taken from
--   `SupplyChainTheory.buybackTransfer` in `Definitions.Def_SupplyChainTheory_contracts`.

import Mathlib
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory ProbabilityTheory

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`buybackTransfer`). -/
def buybackTransfer (D : Measure ℝ) (w b : ℝ) (Q : ℝ) : ℝ := w * Q - b * ORCore.expLeftover D Q

end

end ORCore
