-- Prove2me | solution 1 for ORCore.Bridge.IsDist.CalibratedCE_Convergence_IsDist

import Mathlib
import Definitions.Def_CalibratedCE_Convergence_Game
import Definitions.Def_ORCore_L0_IsDist

theorem solution {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CalibratedCE.Convergence.IsDist p ↔ ORCore.IsDist p :=
  Iff.rfl
