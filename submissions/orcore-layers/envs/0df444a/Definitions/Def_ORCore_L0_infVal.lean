-- Graph-refinement submission | Definitions.Def_ORCore_L0_infVal
-- name    : ORCore_L0_infVal
-- status  : Definition
-- title:
--   infVal: the shared form of 10 local definitions (9 files, 8 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 10 definitions of the base
--   snapshot, written in 9 definition files under names such as `piMin`, `vmin`, `projectLevel`,
--   `pmin`. Text taken from `LogSobolevMC.LowerBound.piMin` in
--   `Definitions.Def_LogSobolevMC_LowerBound_Setting`.

import Mathlib

open scoped BigOperators

namespace ORCore

noncomputable section

/-- Shared form of 10 local definitions (`piMin`, `vmin`, `projectLevel`, `pmin`). -/
def infVal {V : Type*} (π : V → ℝ) : ℝ :=
  ⨅ x, π x

end

end ORCore
