-- Prove2me | solution 1 for ORCore.Bridge.supVal.NonuniformKuramoto_CondII_Dmax

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Constants
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem solution {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondII.Dmax D = ORCore.supVal D :=
  rfl
