-- Prove2me | solution 1 for ORCore.Bridge.supNorm.PipelineInterv_Welfare_supNorm

import Mathlib
import Definitions.Def_PipelineInterv_Welfare_Model
import Definitions.Def_ORCore_L0_supNorm

open Matrix

theorem solution {w : ℕ} (R : Fin w → ℝ) :
    _root_.PipelineInterv.Welfare.supNorm R = ORCore.supNorm R :=
  rfl
