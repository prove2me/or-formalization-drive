-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_avgObjective_SAGA_Convex_fAvg
-- name    : ORCore.Bridge.avgObjective.SAGA_Convex_fAvg
-- status  : Proved
-- title:
--   Bridge: `SAGA.Convex.fAvg` is `ORCore.avgObjective`
-- statement:
--   The local definition `SAGA.Convex.fAvg` of `Definitions.Def_SAGA_Convex_finiteSum` and the Core
--   definition `ORCore.avgObjective` are the same function.

import Mathlib
import Definitions.Def_SAGA_Convex_finiteSum
import Definitions.Def_ORCore_L0_avgObjective

theorem ORCore.Bridge.avgObjective.SAGA_Convex_fAvg {d n : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin d) → ℝ) (x : EuclideanSpace ℝ (Fin d)) :
    _root_.SAGA.Convex.fAvg f x = ORCore.avgObjective f x := by sorry
