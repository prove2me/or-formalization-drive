-- Prove2me | solution 1 for ORCore.Bridge.total.FlagshipMEA_Monopoly_tme

import Mathlib
import Definitions.Def_FlagshipMEA_Monopoly_Model
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (m : Fin n → ℝ) :
    _root_.FlagshipMEA.Monopoly.tme m = ORCore.total m :=
  rfl
