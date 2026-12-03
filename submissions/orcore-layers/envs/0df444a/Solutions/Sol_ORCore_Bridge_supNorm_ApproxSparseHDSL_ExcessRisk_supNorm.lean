-- Prove2me | solution 1 for ORCore.Bridge.supNorm.ApproxSparseHDSL_ExcessRisk_supNorm

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory

theorem solution {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.supNorm v = ORCore.supNorm v :=
  rfl
