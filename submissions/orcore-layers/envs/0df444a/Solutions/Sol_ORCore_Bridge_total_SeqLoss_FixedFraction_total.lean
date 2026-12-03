-- Prove2me | solution 1 for ORCore.Bridge.total.SeqLoss_FixedFraction_total

import Mathlib
import Definitions.Def_SeqLoss_FixedFraction_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (ℓ : Fin n → ℝ) :
    _root_.SeqLoss.FixedFraction.total ℓ = ORCore.total ℓ :=
  rfl
