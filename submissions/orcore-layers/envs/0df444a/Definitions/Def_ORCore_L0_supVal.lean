-- Graph-refinement submission | Definitions.Def_ORCore_L0_supVal
-- name    : ORCore_L0_supVal
-- status  : Definition
-- title:
--   supVal: the shared form of 22 local definitions (18 files, 19 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 22 definitions of the base
--   snapshot, written in 18 definition files under names such as `top`, `lamMax`, `vmax`, `dMax`. Text
--   taken from `ImprovedLinBandits.UCBDelta.bestMean` in
--   `Definitions.Def_ImprovedLinBandits_UCBDelta_armModel`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 22 local definitions (`top`, `lamMax`, `vmax`, `dMax`). -/
def supVal {d : ℕ} (μ : Fin d → ℝ) : ℝ :=
  ⨆ i, μ i

end

end ORCore
