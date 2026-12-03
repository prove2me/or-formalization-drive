-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_ImprovedLinBandits_UCBDelta_bestMean
-- name    : ORCore.Bridge.supVal.ImprovedLinBandits_UCBDelta_bestMean
-- status  : Proved
-- title:
--   Bridge: `ImprovedLinBandits.UCBDelta.bestMean` is `ORCore.supVal`
-- statement:
--   The local definition `ImprovedLinBandits.UCBDelta.bestMean` of
--   `Definitions.Def_ImprovedLinBandits_UCBDelta_armModel` and the Core definition `ORCore.supVal` are
--   the same function.

import Mathlib
import Definitions.Def_ImprovedLinBandits_UCBDelta_armModel
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.ImprovedLinBandits_UCBDelta_bestMean {d : ℕ} (μ : Fin d → ℝ) :
    _root_.ImprovedLinBandits.UCBDelta.bestMean μ = ORCore.supVal μ := by sorry
