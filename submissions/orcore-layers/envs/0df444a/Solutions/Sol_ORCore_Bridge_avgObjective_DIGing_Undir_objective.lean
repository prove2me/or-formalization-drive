-- Prove2me | solution 1 for ORCore.Bridge.avgObjective.DIGing_Undir_objective

import Mathlib
import Definitions.Def_DIGing_Undir_Common
import Definitions.Def_ORCore_L0_avgObjective

theorem solution {n p : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin p) → ℝ) (x : EuclideanSpace ℝ (Fin p)) :
    _root_.DIGing.Undir.objective f x = ORCore.avgObjective f x :=
  rfl
