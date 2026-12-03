-- Prove2me | solution 1 for ORCore.Bridge.grad.Peng1990_SMP_grad

import Mathlib
import Definitions.Def_Peng1990_SMP_ControlProblem
import Definitions.Def_ORCore_L0_grad

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal Matrix

theorem solution {n : ℕ} (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) :
    _root_.Peng1990.SMP.grad f x = ORCore.grad f x :=
  rfl
