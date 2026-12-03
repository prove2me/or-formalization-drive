-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.OffloadGNEP_Mono_eucNorm

import Mathlib
import Definitions.Def_OffloadGNEP_Mono_Setting
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {N : ℕ} (v : Fin N → ℝ) :
    _root_.OffloadGNEP.Mono.eucNorm v = ORCore.l2Norm v :=
  rfl
