-- Prove2me | solution 1 for ORCore.Bridge.dot.DynamicOnlineLP_LowerBound_objective

import Mathlib
import Definitions.Def_DynamicOnlineLP_LowerBound_OnlineLP
import Definitions.Def_ORCore_L0_dot

theorem solution {ι : Type} [Fintype ι] (π : ι → ℝ) (x : ι → ℝ) :
    _root_.DynamicOnlineLP.LowerBound.objective π x = ORCore.dot π x :=
  rfl
