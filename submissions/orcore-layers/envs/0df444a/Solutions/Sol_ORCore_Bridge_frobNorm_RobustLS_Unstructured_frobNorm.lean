-- Prove2me | solution 1 for ORCore.Bridge.frobNorm.RobustLS_Unstructured_frobNorm

import Mathlib
import Definitions.Def_RobustLS_Unstructured_Core
import Definitions.Def_ORCore_L0_frobNorm

open Matrix

theorem solution {ι κ : Type*} [Fintype ι] [Fintype κ] (X : Matrix ι κ ℝ) :
    _root_.RobustLS.Unstructured.frobNorm X = ORCore.frobNorm X :=
  rfl
