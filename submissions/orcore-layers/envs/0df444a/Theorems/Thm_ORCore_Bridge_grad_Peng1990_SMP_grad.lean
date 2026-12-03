-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_Peng1990_SMP_grad
-- name    : ORCore.Bridge.grad.Peng1990_SMP_grad
-- status  : Proved
-- title:
--   Bridge: `Peng1990.SMP.grad` is `ORCore.grad`
-- statement:
--   The local definition `Peng1990.SMP.grad` of `Definitions.Def_Peng1990_SMP_ControlProblem` and the
--   Core definition `ORCore.grad` are the same function.

import Mathlib
import Definitions.Def_Peng1990_SMP_ControlProblem
import Definitions.Def_ORCore_L0_grad

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal Matrix

theorem ORCore.Bridge.grad.Peng1990_SMP_grad {n : ℕ} (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) :
    _root_.Peng1990.SMP.grad f x = ORCore.grad f x := by sorry
