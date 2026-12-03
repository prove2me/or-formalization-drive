-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.GPhNGIDiffusion_EMError_hsNorm

import Mathlib
import Definitions.Def_GPhNGIDiffusion_EMError_Model
import Definitions.Def_ORCore_L0_hsNorm

open Matrix

theorem solution {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    _root_.GPhNGIDiffusion.EMError.hsNorm A = ORCore.hsNorm A :=
  rfl
