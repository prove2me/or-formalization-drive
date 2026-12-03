-- Prove2me | solution 1 for ORCore.Bridge.dot.ConstrNestedLogit_Space_knapsackLPObjective

import Mathlib
import Definitions.Def_ConstrNestedLogit_Space_KnapsackLP
import Definitions.Def_ORCore_L0_dot

theorem solution {n : ℕ} (a : Fin n → ℝ) (x : Fin n → ℝ) :
    _root_.ConstrNestedLogit.Space.knapsackLPObjective a x = ORCore.dot a x :=
  rfl
