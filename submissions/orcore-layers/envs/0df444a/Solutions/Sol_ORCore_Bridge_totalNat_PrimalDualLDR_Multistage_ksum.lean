-- Prove2me | solution 1 for ORCore.Bridge.totalNat.PrimalDualLDR_Multistage_ksum

import Mathlib
import Definitions.Def_PrimalDualLDR_Multistage_Basic
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory

theorem solution {T : ℕ} (kk : Fin T → ℕ) :
    _root_.PrimalDualLDR.Multistage.ksum kk = ORCore.totalNat kk :=
  rfl
