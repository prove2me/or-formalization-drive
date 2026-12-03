-- Prove2me | solution 1 for ORCore.Bridge.IsDist.StatComplexityDM_LowerBound_IsDist

import Mathlib
import Definitions.Def_StatComplexityDM_LowerBound_Core
import Definitions.Def_ORCore_L0_IsDist

theorem solution {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.StatComplexityDM.LowerBound.IsDist μ ↔ ORCore.IsDist μ :=
  Iff.rfl
