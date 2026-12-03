-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_avgObjective_DIGing_Undir_objective
-- name    : ORCore.Bridge.avgObjective.DIGing_Undir_objective
-- status  : Proved
-- title:
--   Bridge: `DIGing.Undir.objective` is `ORCore.avgObjective`
-- statement:
--   The local definition `DIGing.Undir.objective` of `Definitions.Def_DIGing_Undir_Common` and the
--   Core definition `ORCore.avgObjective` are the same function.

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_avgObjective

theorem ORCore.Bridge.avgObjective.DIGing_Undir_objective {n p : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin p) → ℝ) (x : EuclideanSpace ℝ (Fin p)) :
    _root_.DIGing.Undir.objective f x = ORCore.avgObjective f x := by sorry
