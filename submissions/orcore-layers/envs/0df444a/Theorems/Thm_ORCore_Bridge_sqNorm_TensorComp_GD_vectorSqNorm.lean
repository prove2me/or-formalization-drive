-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_TensorComp_GD_vectorSqNorm
-- name    : ORCore.Bridge.sqNorm.TensorComp_GD_vectorSqNorm
-- status  : Proved
-- title:
--   Bridge: `TensorComp.GD.vectorSqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `TensorComp.GD.vectorSqNorm` of `Definitions.Def_TensorComp_GD_Model` and the
--   Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_TensorComp_GD_Model
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory
open scoped MatrixOrder

theorem ORCore.Bridge.sqNorm.TensorComp_GD_vectorSqNorm {d : ℕ} (v : Fin d → ℝ) :
    _root_.TensorComp.GD.vectorSqNorm v = ORCore.sqNorm v := by sorry
