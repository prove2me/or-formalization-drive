-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.GMCPBandit_Regret_l2

import Mathlib
import Definitions.Def_GMCPBandit_Regret_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.GMCPBandit.Regret.l2 v = ORCore.l2Norm v :=
  rfl
