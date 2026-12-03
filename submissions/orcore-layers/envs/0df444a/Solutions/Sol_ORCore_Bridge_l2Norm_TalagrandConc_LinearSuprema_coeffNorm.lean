-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.TalagrandConc_LinearSuprema_coeffNorm

import Mathlib
import Definitions.Def_TalagrandConc_LinearSuprema_Basic
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {N : ℕ} (α : Fin N → ℝ) :
    _root_.TalagrandConc.LinearSuprema.coeffNorm α = ORCore.l2Norm α :=
  rfl
