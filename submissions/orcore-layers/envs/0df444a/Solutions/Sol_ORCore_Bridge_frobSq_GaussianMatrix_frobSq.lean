-- Prove2me | solution 1 for ORCore.Bridge.frobSq.GaussianMatrix_frobSq

import Mathlib
import Definitions.Def_GaussianMatrix_basic
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory
open scoped Matrix

theorem solution {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) :
    _root_.GaussianMatrix.frobSq A = ORCore.frobSq A :=
  rfl
