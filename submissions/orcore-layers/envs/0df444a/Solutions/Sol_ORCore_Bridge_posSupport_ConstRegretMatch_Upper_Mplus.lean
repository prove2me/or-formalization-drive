-- Prove2me | solution 1 for ORCore.Bridge.posSupport.ConstRegretMatch_Upper_Mplus

import Mathlib
import Definitions.Def_ConstRegretMatch_Upper_SPP
import Definitions.Def_ORCore_L0_posSupport

theorem solution {d : ℕ} (z : Fin d → ℝ) :
    _root_.ConstRegretMatch.Upper.Mplus z = ORCore.posSupport z :=
  rfl
