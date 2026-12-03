-- Prove2me | solution 1 for ORCore.Bridge.l2NormOfSq.TensorComp_GD_vectorNorm

import Mathlib
import Definitions.Def_TensorComp_GD_Model
import Definitions.Def_ORCore_L1_l2NormOfSq

open MeasureTheory ProbabilityTheory
open scoped MatrixOrder

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.TensorComp.GD.vectorNorm v = ORCore.l2NormOfSq v :=
  rfl
