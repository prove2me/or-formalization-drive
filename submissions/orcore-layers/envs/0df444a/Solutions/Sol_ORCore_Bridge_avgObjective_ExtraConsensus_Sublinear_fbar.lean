-- Prove2me | solution 1 for ORCore.Bridge.avgObjective.ExtraConsensus_Sublinear_fbar

import Mathlib
import Definitions.Def_ExtraConsensus_Sublinear_Model
import Definitions.Def_ORCore_L0_avgObjective

open Matrix

theorem solution {n p : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin p) → ℝ) (y : EuclideanSpace ℝ (Fin p)) :
    _root_.ExtraConsensus.Sublinear.fbar f y = ORCore.avgObjective f y :=
  rfl
