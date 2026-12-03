-- Prove2me | solution 1 for ORCore.Bridge.avgObjective.SAGA_Convex_fAvg

import Mathlib
import Definitions.Def_SAGA_Convex_finiteSum
import Definitions.Def_ORCore_L0_avgObjective

theorem solution {d n : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin d) → ℝ) (x : EuclideanSpace ℝ (Fin d)) :
    _root_.SAGA.Convex.fAvg f x = ORCore.avgObjective f x :=
  rfl
