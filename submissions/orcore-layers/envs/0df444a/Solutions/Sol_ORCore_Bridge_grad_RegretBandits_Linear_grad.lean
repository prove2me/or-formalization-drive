-- Prove2me | solution 1 for ORCore.Bridge.grad.RegretBandits_Linear_grad

import Mathlib
import Definitions.Def_RegretBandits_Linear_ConvexBasics
import Definitions.Def_ORCore_L0_grad

open Filter Topology

theorem solution {d : ℕ} (F : (Fin d → ℝ) → ℝ) (x : Fin d → ℝ) :
    _root_.RegretBandits.Linear.grad F x = ORCore.grad F x :=
  rfl
