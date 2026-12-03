-- Prove2me | solution 1 for ORCore.Bridge.supVal.ImprovedLinBandits_UCBDelta_bestMean

import Mathlib
import Definitions.Def_ImprovedLinBandits_UCBDelta_armModel
import Definitions.Def_ORCore_L0_supVal

theorem solution {d : ℕ} (μ : Fin d → ℝ) :
    _root_.ImprovedLinBandits.UCBDelta.bestMean μ = ORCore.supVal μ :=
  rfl
