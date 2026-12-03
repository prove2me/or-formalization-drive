-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.AdaptiveProtection_Convergence_partialSum

import Mathlib
import Definitions.Def_AdaptiveProtection_Convergence_Setting
import Definitions.Def_ORCore_L0_sumIcc

open MeasureTheory

theorem solution (x : ℕ → ℝ) (i : ℕ) :
    _root_.AdaptiveProtection.Convergence.partialSum x i = ORCore.sumIcc x i :=
  rfl
