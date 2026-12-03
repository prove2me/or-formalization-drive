-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.NonuniformKuramoto_CondI_norm2

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondI_Constants
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondI.norm2 x = ORCore.l2Norm x :=
  rfl
