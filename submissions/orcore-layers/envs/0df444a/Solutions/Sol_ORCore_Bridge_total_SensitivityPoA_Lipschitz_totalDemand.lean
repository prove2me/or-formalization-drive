-- Prove2me | solution 1 for ORCore.Bridge.total.SensitivityPoA_Lipschitz_totalDemand

import Mathlib
import Definitions.Def_SensitivityPoA_Lipschitz_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (d : Fin n → ℝ) :
    _root_.SensitivityPoA.Lipschitz.totalDemand d = ORCore.total d :=
  rfl
