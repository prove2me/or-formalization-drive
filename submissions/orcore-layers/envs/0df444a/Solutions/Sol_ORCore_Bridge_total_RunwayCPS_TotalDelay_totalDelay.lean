-- Prove2me | solution 1 for ORCore.Bridge.total.RunwayCPS_TotalDelay_totalDelay

import Mathlib
import Definitions.Def_RunwayCPS_TotalDelay_Network
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (t : Fin n → ℝ) :
    _root_.RunwayCPS.TotalDelay.totalDelay t = ORCore.total t :=
  rfl
