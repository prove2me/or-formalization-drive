-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.DriftLinBandit_BOB_l2

import Mathlib
import Definitions.Def_DriftLinBandit_BOB_Model
import Definitions.Def_ORCore_L0_l2NormDot

open MeasureTheory ProbabilityTheory Matrix

theorem solution {d : ℕ} (x : Fin d → ℝ) :
    _root_.DriftLinBandit.BOB.l2 x = ORCore.l2NormDot x :=
  rfl
