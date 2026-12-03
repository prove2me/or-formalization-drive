-- Prove2me | solution 1 for ORCore.Bridge.IsDist.PipelineInterv_Welfare_IsDist

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_IsDist

open Matrix

theorem solution {w : ℕ} (D : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.IsDist D ↔ ORCore.IsDist D :=
  Iff.rfl
