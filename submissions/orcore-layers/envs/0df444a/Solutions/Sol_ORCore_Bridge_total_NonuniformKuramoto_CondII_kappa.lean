-- Prove2me | solution 1 for ORCore.Bridge.total.NonuniformKuramoto_CondII_kappa

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Constants
import Definitions.Def_ORCore_L0_total

open Matrix

theorem solution {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondII.kappa D = ORCore.total D :=
  rfl
