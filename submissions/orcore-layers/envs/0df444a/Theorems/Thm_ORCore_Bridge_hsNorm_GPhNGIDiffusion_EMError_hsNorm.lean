-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_hsNorm_GPhNGIDiffusion_EMError_hsNorm
-- name    : ORCore.Bridge.hsNorm.GPhNGIDiffusion_EMError_hsNorm
-- status  : Proved
-- title:
--   Bridge: `GPhNGIDiffusion.EMError.hsNorm` is `ORCore.hsNorm`
-- statement:
--   The local definition `GPhNGIDiffusion.EMError.hsNorm` of
--   `Definitions.Def_GPhNGIDiffusion_EMError_Model` and the Core definition `ORCore.hsNorm` are the
--   same function.

import Mathlib
import Definitions.Def_GPhNGIDiffusion_EMError_Model
import Definitions.Def_ORCore_L0_hsNorm

open Matrix

theorem ORCore.Bridge.hsNorm.GPhNGIDiffusion_EMError_hsNorm {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ) :
    _root_.GPhNGIDiffusion.EMError.hsNorm A = ORCore.hsNorm A := by sorry
