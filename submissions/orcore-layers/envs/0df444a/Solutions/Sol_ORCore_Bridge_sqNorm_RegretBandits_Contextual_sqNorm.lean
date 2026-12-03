-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.RegretBandits_Contextual_sqNorm

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Multiclass
import Definitions.Def_ORCore_L0_sqNorm

theorem solution {d : ℕ} (x : Fin d → ℝ) :
    _root_.RegretBandits.Contextual.sqNorm x = ORCore.sqNorm x :=
  rfl
