-- Prove2me | solution 1 for ORCore.Bridge.supVal.DIGing_Undir_muhat

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_supVal

theorem solution {n : ℕ} (mu : Fin n → ℝ) :
    _root_.DIGing.Undir.muhat mu = ORCore.supVal mu :=
  rfl
