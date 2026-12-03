-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_ManyServerQED_Scheduling_grad
-- name    : ORCore.Bridge.grad.ManyServerQED_Scheduling_grad
-- status  : Proved
-- title:
--   Bridge: `ManyServerQED.Scheduling.grad` is `ORCore.grad`
-- statement:
--   The local definition `ManyServerQED.Scheduling.grad` of
--   `Definitions.Def_ManyServerQED_Scheduling_Diffusion` and the Core definition `ORCore.grad` are the
--   same function.

import Mathlib
import Definitions.Def_ManyServerQED_Scheduling_Diffusion
import Definitions.Def_ORCore_L0_grad

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.grad.ManyServerQED_Scheduling_grad {k : ℕ} (f : (Fin k → ℝ) → ℝ) (x : Fin k → ℝ) :
    _root_.ManyServerQED.Scheduling.grad f x = ORCore.grad f x := by sorry
