-- Prove2me | solution 1 for ORCore.Bridge.total.SensitivityPoA_NoUniform_totalDemand

import Mathlib
import Definitions.Def_SensitivityPoA_NoUniform_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {Sd : ℕ} (d : Fin Sd → ℝ) :
    _root_.SensitivityPoA.NoUniform.totalDemand d = ORCore.total d :=
  rfl
