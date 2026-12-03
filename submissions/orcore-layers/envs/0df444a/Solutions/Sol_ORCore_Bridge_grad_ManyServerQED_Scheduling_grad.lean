-- Prove2me | solution 1 for ORCore.Bridge.grad.ManyServerQED_Scheduling_grad

import Mathlib
import Definitions.Def_ManyServerQED_Scheduling_Diffusion
import Definitions.Def_ORCore_L0_grad

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {k : ℕ} (f : (Fin k → ℝ) → ℝ) (x : Fin k → ℝ) :
    _root_.ManyServerQED.Scheduling.grad f x = ORCore.grad f x :=
  rfl
