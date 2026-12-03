-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RobustSpecClust_Round_vecNorm

import Mathlib
import Definitions.Def_RobustSpecClust_Round_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {κ : Type*} [Fintype κ] (x : κ → ℝ) :
    _root_.RobustSpecClust.Round.vecNorm x = ORCore.l2Norm x :=
  rfl
