-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.HighDimStat_SparseLinear_l1Norm

import Mathlib
import Definitions.Def_HighDimStat_SparseLinear_L1Norm
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {d : ℕ} (θ : Fin d → ℝ) :
    _root_.HighDimStat.SparseLinear.l1Norm θ = ORCore.l1Norm θ :=
  rfl
