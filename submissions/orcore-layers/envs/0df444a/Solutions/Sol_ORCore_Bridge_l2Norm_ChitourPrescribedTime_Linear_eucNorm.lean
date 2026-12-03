-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ChitourPrescribedTime_Linear_eucNorm

import Mathlib
import Definitions.Def_ChitourPrescribedTime_Linear_chain
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.ChitourPrescribedTime.Linear.eucNorm v = ORCore.l2Norm v :=
  rfl
