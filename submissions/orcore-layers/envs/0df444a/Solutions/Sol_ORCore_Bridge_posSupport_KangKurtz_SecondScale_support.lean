-- Prove2me | solution 1 for ORCore.Bridge.posSupport.KangKurtz_SecondScale_support

import Mathlib
import Definitions.Def_KangKurtz_SecondScale_Setting
import Definitions.Def_ORCore_L0_posSupport

theorem solution {s : ℕ} (θ : Fin s → ℝ) :
    _root_.KangKurtz.SecondScale.support θ = ORCore.posSupport θ :=
  rfl
