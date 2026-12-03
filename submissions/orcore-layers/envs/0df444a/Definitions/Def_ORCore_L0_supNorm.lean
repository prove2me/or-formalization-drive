-- Graph-refinement submission | Definitions.Def_ORCore_L0_supNorm
-- name    : ORCore_L0_supNorm
-- status  : Definition
-- title:
--   supNorm: the shared form of 17 local definitions (17 files, 16 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 17 definitions of the base
--   snapshot, written in 17 definition files under names such as `supNorm`, `normInf`, `linfNorm`,
--   `maxNorm`. Text taken from `RobustDP.Discounted.supNorm` in
--   `Definitions.Def_RobustDP_Discounted_Bellman`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 17 local definitions (`supNorm`, `normInf`, `linfNorm`, `maxNorm`). -/
def supNorm {S : Type*} (V : S → ℝ) : ℝ :=
  ⨆ s, |V s|

end

end ORCore
