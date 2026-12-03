-- Prove2me | solution 1 for ORCore.Bridge.supVal.DIGing_Undir_Lmax

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_supVal

theorem solution {n : ℕ} (Lc : Fin n → ℝ) :
    _root_.DIGing.Undir.Lmax Lc = ORCore.supVal Lc :=
  rfl
