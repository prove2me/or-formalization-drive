-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.RegMCBSDE_Projection_frobNorm

import Mathlib
import Definitions.Def_RegMCBSDE_Projection_Setting
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory ProbabilityTheory

theorem solution {d q : ℕ} (A : Matrix (Fin d) (Fin q) ℝ) :
    _root_.RegMCBSDE.Projection.frobNorm A = ORCore.frobNorm A :=
  rfl
