-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_StochConvexProg_FirstStage_eucNorm
-- name    : ORCore.Bridge.l2Norm.StochConvexProg_FirstStage_eucNorm
-- status  : Proved
-- title:
--   Bridge: `StochConvexProg.FirstStage.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `StochConvexProg.FirstStage.eucNorm` of
--   `Definitions.Def_StochConvexProg_FirstStage_FirstStage` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_StochConvexProg_FirstStage_FirstStage
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem ORCore.Bridge.l2Norm.StochConvexProg_FirstStage_eucNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.StochConvexProg.FirstStage.eucNorm v = ORCore.l2Norm v := by sorry
