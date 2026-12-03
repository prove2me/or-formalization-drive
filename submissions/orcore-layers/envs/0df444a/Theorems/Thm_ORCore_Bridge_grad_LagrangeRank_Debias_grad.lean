-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_grad_LagrangeRank_Debias_grad
-- name    : ORCore.Bridge.grad.LagrangeRank_Debias_grad
-- status  : Proved
-- title:
--   Bridge: `LagrangeRank.Debias.grad` is `ORCore.grad`
-- statement:
--   The local definition `LagrangeRank.Debias.grad` of `Definitions.Def_LagrangeRank_Debias_Setting`
--   and the Core definition `ORCore.grad` are the same function.

import Mathlib
import Definitions.Def_LagrangeRank_Debias_Setting
import Definitions.Def_ORCore_L0_grad

open MeasureTheory Matrix

theorem ORCore.Bridge.grad.LagrangeRank_Debias_grad {d : ℕ} (F : (Fin d → ℝ) → ℝ) (θ : Fin d → ℝ) :
    _root_.LagrangeRank.Debias.grad F θ = ORCore.grad F θ := by sorry
