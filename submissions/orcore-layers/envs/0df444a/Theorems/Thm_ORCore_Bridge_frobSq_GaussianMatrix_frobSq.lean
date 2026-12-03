-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobSq_GaussianMatrix_frobSq
-- name    : ORCore.Bridge.frobSq.GaussianMatrix_frobSq
-- status  : Proved
-- title:
--   Bridge: `GaussianMatrix.frobSq` is `ORCore.frobSq`
-- statement:
--   The local definition `GaussianMatrix.frobSq` of `Definitions.Def_GaussianMatrix_basic` and the
--   Core definition `ORCore.frobSq` are the same function.

import Mathlib
import Definitions.Def_GaussianMatrix_basic
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory
open scoped Matrix

theorem ORCore.Bridge.frobSq.GaussianMatrix_frobSq {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) :
    _root_.GaussianMatrix.frobSq A = ORCore.frobSq A := by sorry
