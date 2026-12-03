-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.TensorComp_GD_vectorSqNorm

import Mathlib
import Definitions.Def_TensorComp_GD_Model
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory
open scoped MatrixOrder

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.TensorComp.GD.vectorSqNorm v = ORCore.sqNorm v :=
  rfl
