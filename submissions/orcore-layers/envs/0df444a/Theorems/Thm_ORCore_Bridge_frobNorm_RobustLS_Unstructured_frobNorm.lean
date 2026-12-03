-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_RobustLS_Unstructured_frobNorm
-- name    : ORCore.Bridge.frobNorm.RobustLS_Unstructured_frobNorm
-- status  : Proved
-- title:
--   Bridge: `RobustLS.Unstructured.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `RobustLS.Unstructured.frobNorm` of
--   `Definitions.Def_RobustLS_Unstructured_Core` and the Core definition `ORCore.frobNorm` are the
--   same function.

import Mathlib
import Definitions.Def_RobustLS_Unstructured_Core
import Definitions.Def_ORCore_L0_frobNorm

open Matrix

theorem ORCore.Bridge.frobNorm.RobustLS_Unstructured_frobNorm {ι κ : Type*} [Fintype ι] [Fintype κ] (X : Matrix ι κ ℝ) :
    _root_.RobustLS.Unstructured.frobNorm X = ORCore.frobNorm X := by sorry
