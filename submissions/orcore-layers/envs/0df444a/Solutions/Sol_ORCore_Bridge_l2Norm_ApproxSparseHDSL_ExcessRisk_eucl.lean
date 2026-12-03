-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.ApproxSparseHDSL_ExcessRisk_eucl

import Mathlib
import Definitions.Def_ApproxSparseHDSL_ExcessRisk_Penalty
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem solution {ι : Type} [Fintype ι] (v : ι → ℝ) :
    _root_.ApproxSparseHDSL.ExcessRisk.eucl v = ORCore.l2Norm v :=
  rfl
