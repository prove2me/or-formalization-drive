-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.ApproxSparseHDSL_ExcessRisk_l1

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem solution {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.l1 v = ORCore.l1Norm v :=
  rfl
