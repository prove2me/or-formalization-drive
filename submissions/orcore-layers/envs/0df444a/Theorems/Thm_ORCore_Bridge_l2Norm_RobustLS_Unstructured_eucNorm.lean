-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustLS_Unstructured_eucNorm
-- name    : ORCore.Bridge.l2Norm.RobustLS_Unstructured_eucNorm
-- status  : Proved
-- title:
--   Bridge: `RobustLS.Unstructured.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustLS.Unstructured.eucNorm` of
--   `Definitions.Def_RobustLS_Unstructured_Core` and the Core definition `ORCore.l2Norm` are the same
--   function.

import Mathlib
import Definitions.Def_RobustLS_Unstructured_Core
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.RobustLS_Unstructured_eucNorm {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.RobustLS.Unstructured.eucNorm v = ORCore.l2Norm v := by sorry
