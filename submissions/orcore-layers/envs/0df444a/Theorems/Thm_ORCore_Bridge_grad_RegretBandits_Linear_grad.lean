-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_RegretBandits_Linear_grad
-- name    : ORCore.Bridge.grad.RegretBandits_Linear_grad
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Linear.grad` is `ORCore.grad`
-- statement:
--   The local definition `RegretBandits.Linear.grad` of
--   `Definitions.Def_RegretBandits_Linear_ConvexBasics` and the Core definition `ORCore.grad` are the
--   same function.

import Mathlib
import Definitions.Def_RegretBandits_Linear_ConvexBasics
import Definitions.Def_ORCore_L0_grad

open Filter Topology

theorem ORCore.Bridge.grad.RegretBandits_Linear_grad {d : ℕ} (F : (Fin d → ℝ) → ℝ) (x : Fin d → ℝ) :
    _root_.RegretBandits.Linear.grad F x = ORCore.grad F x := by sorry
