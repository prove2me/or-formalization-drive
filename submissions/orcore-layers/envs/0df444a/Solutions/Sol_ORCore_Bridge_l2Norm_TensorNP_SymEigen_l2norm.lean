-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.TensorNP_SymEigen_l2norm

import Mathlib
import Definitions.Def_TensorNP_SymEigen_Defs
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {ι : Type*} [Fintype ι] (x : ι → ℝ) :
    _root_.TensorNP.SymEigen.l2norm x = ORCore.l2Norm x :=
  rfl
