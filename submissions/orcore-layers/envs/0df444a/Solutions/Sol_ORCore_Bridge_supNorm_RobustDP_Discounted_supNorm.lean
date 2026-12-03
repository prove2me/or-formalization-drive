-- Prove2me | solution 1 for ORCore.Bridge.supNorm.RobustDP_Discounted_supNorm

import Mathlib
import Definitions.Def_RobustDP_Discounted_Bellman
import Definitions.Def_ORCore_L0_supNorm

theorem solution {S : Type*} [Countable S] (V : S → ℝ) :
    _root_.RobustDP.Discounted.supNorm V = ORCore.supNorm V :=
  rfl
