-- Prove2me | solution 1 for ORCore.Bridge.total.SensitivityPoA_Continuity_totalDemand

import Mathlib
import Definitions.Def_SensitivityPoA_Continuity_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {N : _root_.SensitivityPoA.Continuity.Network} (d : Fin N.Sd → ℝ) :
    _root_.SensitivityPoA.Continuity.totalDemand d = ORCore.total d :=
  rfl
