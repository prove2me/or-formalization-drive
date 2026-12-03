-- Prove2me | solution 1 for ORCore.Bridge.total.SensitivityPoA_Holder_totalDemand

import Mathlib
import Definitions.Def_SensitivityPoA_Holder_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {Sd : ℕ} (d : Fin Sd → ℝ) :
    _root_.SensitivityPoA.Holder.totalDemand d = ORCore.total d :=
  rfl
