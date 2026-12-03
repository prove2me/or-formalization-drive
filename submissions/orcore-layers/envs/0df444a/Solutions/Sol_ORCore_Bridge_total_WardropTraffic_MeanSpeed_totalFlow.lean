-- Prove2me | solution 1 for ORCore.Bridge.total.WardropTraffic_MeanSpeed_totalFlow

import Mathlib
import Definitions.Def_WardropTraffic_MeanSpeed_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {C : ℕ} (q : Fin C → ℝ) :
    _root_.WardropTraffic.MeanSpeed.totalFlow q = ORCore.total q :=
  rfl
