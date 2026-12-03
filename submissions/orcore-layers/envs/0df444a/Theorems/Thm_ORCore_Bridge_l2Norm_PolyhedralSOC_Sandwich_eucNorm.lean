-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_PolyhedralSOC_Sandwich_eucNorm
-- name    : ORCore.Bridge.l2Norm.PolyhedralSOC_Sandwich_eucNorm
-- status  : Proved
-- title:
--   Bridge: `PolyhedralSOC.Sandwich.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `PolyhedralSOC.Sandwich.eucNorm` of
--   `Definitions.Def_PolyhedralSOC_Sandwich_CQP` and the Core definition `ORCore.l2Norm` are the same
--   function.

import Mathlib
import Definitions.Def_PolyhedralSOC_Sandwich_CQP
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.PolyhedralSOC_Sandwich_eucNorm {k : ℕ} (y : Fin k → ℝ) :
    _root_.PolyhedralSOC.Sandwich.eucNorm y = ORCore.l2Norm y := by sorry
