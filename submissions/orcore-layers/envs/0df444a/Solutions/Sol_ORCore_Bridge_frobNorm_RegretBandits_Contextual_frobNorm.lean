-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.RegretBandits_Contextual_frobNorm

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Multiclass
import Definitions.Def_ORCore_L0_frobNorm

theorem solution {K d : ℕ} (U : Matrix (Fin K) (Fin d) ℝ) :
    _root_.RegretBandits.Contextual.frobNorm U = ORCore.frobNorm U :=
  rfl
