-- Graph-refinement submission | Definitions.Def_ORCore_L0_ones
-- name    : ORCore_L0_ones
-- status  : Definition
-- title:
--   ones: the shared form of 14 local definitions (14 files, 12 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 14 definitions of the base
--   snapshot, written in 14 definition files under names such as `ones`, `d19`, `d6`, `eN`. Text taken
--   from `RiskEU.OOSUVar.ones` in `Definitions.Def_RiskEU_OOSUVar_Setting`.

import Mathlib

open MeasureTheory ProbabilityTheory Matrix

namespace ORCore

noncomputable section

/-- Shared form of 14 local definitions (`ones`, `d19`, `d6`, `eN`). -/
def ones (N : ℕ) : Fin N → ℝ := fun _ => 1

end

end ORCore
