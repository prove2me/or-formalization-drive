-- Prove2me | solution 1 for ORCore.Bridge.avgObjective.StochQuasiNewton_SQN_objective

import Mathlib
import Definitions.Def_StochQuasiNewton_SQN_FiniteSum
import Definitions.Def_ORCore_L0_avgObjective

open scoped RealInnerProductSpace

theorem solution {n N : ℕ} (f : Fin N → EuclideanSpace ℝ (Fin n) → ℝ) (w : EuclideanSpace ℝ (Fin n)) :
    _root_.StochQuasiNewton.SQN.objective f w = ORCore.avgObjective f w :=
  rfl
