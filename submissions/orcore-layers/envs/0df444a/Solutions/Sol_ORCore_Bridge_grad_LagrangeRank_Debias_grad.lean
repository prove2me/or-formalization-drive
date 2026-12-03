-- Prove2me | solution 1 for ORCore.Bridge.grad.LagrangeRank_Debias_grad

import Mathlib
import Definitions.Def_LagrangeRank_Debias_Setting
import Definitions.Def_ORCore_L0_grad

open MeasureTheory Matrix

theorem solution {d : ℕ} (F : (Fin d → ℝ) → ℝ) (θ : Fin d → ℝ) :
    _root_.LagrangeRank.Debias.grad F θ = ORCore.grad F θ :=
  rfl
