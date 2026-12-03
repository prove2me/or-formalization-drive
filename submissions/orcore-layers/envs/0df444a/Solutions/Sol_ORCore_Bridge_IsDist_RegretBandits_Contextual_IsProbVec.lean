-- Prove2me | solution 1 for ORCore.Bridge.IsDist.RegretBandits_Contextual_IsProbVec

import Mathlib
import Definitions.Def_RegretBandits_Contextual_Protocol
import Definitions.Def_ORCore_L0_IsDist

theorem solution {m : ℕ} (w : Fin m → ℝ) :
    _root_.RegretBandits.Contextual.IsProbVec w ↔ ORCore.IsDist w :=
  Iff.rfl
