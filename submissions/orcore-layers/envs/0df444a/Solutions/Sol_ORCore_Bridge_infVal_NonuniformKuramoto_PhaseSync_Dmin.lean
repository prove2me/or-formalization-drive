-- Prove2me | solution 1 for ORCore.Bridge.infVal.NonuniformKuramoto_PhaseSync_Dmin

import Mathlib
import Definitions.Def_NonuniformKuramoto_PhaseSync_Rate
import Definitions.Def_ORCore_L0_infVal

theorem solution {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.PhaseSync.Dmin D = ORCore.infVal D :=
  rfl
