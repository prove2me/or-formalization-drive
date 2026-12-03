-- Prove2me | solution 1 for ORCore.Bridge.supNorm.HighDimStat_SparseLinear_linfNorm

import Mathlib
import Definitions.Def_HighDimStat_SparseLinear_LInftyNorm
import Definitions.Def_ORCore_L0_supNorm

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.HighDimStat.SparseLinear.linfNorm v = ORCore.supNorm v :=
  rfl
