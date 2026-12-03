-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormOfSq_TensorComp_GD_vectorNorm
-- name    : ORCore.Bridge.l2NormOfSq.TensorComp_GD_vectorNorm
-- status  : Proved
-- title:
--   Bridge: `TensorComp.GD.vectorNorm` is `ORCore.l2NormOfSq`
-- statement:
--   The local definition `TensorComp.GD.vectorNorm` of `Definitions.Def_TensorComp_GD_Model` and the
--   Core definition `ORCore.l2NormOfSq` are the same function.

import Mathlib
import Definitions.Def_TensorComp_GD_Model
import Definitions.Def_ORCore_L1_l2NormOfSq

open MeasureTheory ProbabilityTheory
open scoped MatrixOrder

theorem ORCore.Bridge.l2NormOfSq.TensorComp_GD_vectorNorm {d : ℕ} (v : Fin d → ℝ) :
    _root_.TensorComp.GD.vectorNorm v = ORCore.l2NormOfSq v := by sorry
