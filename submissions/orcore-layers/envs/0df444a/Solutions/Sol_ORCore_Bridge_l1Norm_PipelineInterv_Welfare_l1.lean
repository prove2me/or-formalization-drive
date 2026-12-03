-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.PipelineInterv_Welfare_l1

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_l1Norm

open Matrix

theorem solution {w : ℕ} (x : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.l1 x = ORCore.l1Norm x :=
  rfl
