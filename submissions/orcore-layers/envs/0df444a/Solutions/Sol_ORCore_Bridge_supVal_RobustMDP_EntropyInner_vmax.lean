-- Prove2me | solution 1 for ORCore.Bridge.supVal.RobustMDP_EntropyInner_vmax

import Mathlib
import Definitions.Def_RobustMDP_EntropyInner_dualFunction
import Definitions.Def_ORCore_L0_supVal

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.RobustMDP.EntropyInner.vmax v = ORCore.supVal v :=
  rfl
