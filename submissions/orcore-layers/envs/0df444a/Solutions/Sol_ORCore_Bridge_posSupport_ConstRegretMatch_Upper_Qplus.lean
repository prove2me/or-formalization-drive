-- Prove2me | solution 1 for ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Qplus

import Mathlib
import Definitions.Def_ConstRegretMatch_Upper_SPP
import Definitions.Def_ORCore_L0_posSupport

theorem solution {n : ℕ} (s : Fin n → ℝ) :
    _root_.ConstRegretMatch.Upper.Qplus s = ORCore.posSupport s :=
  rfl
