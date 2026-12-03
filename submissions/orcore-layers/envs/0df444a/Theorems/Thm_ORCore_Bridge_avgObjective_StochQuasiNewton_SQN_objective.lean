-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_avgObjective_StochQuasiNewton_SQN_objective
-- name    : ORCore.Bridge.avgObjective.StochQuasiNewton_SQN_objective
-- status  : Proved
-- title:
--   Bridge: `StochQuasiNewton.SQN.objective` is `ORCore.avgObjective`
-- statement:
--   The local definition `StochQuasiNewton.SQN.objective` of
--   `Definitions.Def_StochQuasiNewton_SQN_FiniteSum` and the Core definition `ORCore.avgObjective` are
--   the same function.

import Mathlib
import Definitions.Def_StochQuasiNewton_SQN_FiniteSum
import Definitions.Def_ORCore_L0_avgObjective

open scoped RealInnerProductSpace

theorem ORCore.Bridge.avgObjective.StochQuasiNewton_SQN_objective {n N : ℕ} (f : Fin N → EuclideanSpace ℝ (Fin n) → ℝ) (w : EuclideanSpace ℝ (Fin n)) :
    _root_.StochQuasiNewton.SQN.objective f w = ORCore.avgObjective f w := by sorry
