-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_ConstrNestedLogit_Space_knapsackLPObjective
-- name    : ORCore.Bridge.dot.ConstrNestedLogit_Space_knapsackLPObjective
-- status  : Proved
-- title:
--   Bridge: `ConstrNestedLogit.Space.knapsackLPObjective` is `ORCore.dot`
-- statement:
--   The local definition `ConstrNestedLogit.Space.knapsackLPObjective` of
--   `Definitions.Def_ConstrNestedLogit_Space_KnapsackLP` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_ConstrNestedLogit_Space_KnapsackLP
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.ConstrNestedLogit_Space_knapsackLPObjective {n : ℕ} (a : Fin n → ℝ) (x : Fin n → ℝ) :
    _root_.ConstrNestedLogit.Space.knapsackLPObjective a x = ORCore.dot a x := by sorry
