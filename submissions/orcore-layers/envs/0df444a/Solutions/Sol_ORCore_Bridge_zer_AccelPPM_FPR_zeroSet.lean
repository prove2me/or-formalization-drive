-- Prove2me | solution 1 for ORCore.Bridge.zer.AccelPPM_FPR_zeroSet

import Mathlib
import Definitions.Def_AccelPPM_FPR_IsMaximalMonotone
import Definitions.Def_ORCore_L0_zer

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (M : H → Set H) :
    _root_.AccelPPM.FPR.zeroSet M = ORCore.zer M :=
  rfl
