-- Prove2me | solution 1 for ORCore.Bridge.hsNorm.TDApprox_Conv_frobNorm

import Mathlib
import Definitions.Def_TDApprox_Conv_Model
import Definitions.Def_ORCore_L0_hsNorm

open MeasureTheory ProbabilityTheory Finset Matrix

theorem solution {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) :
    _root_.TDApprox.Conv.frobNorm M = ORCore.hsNorm M :=
  rfl
