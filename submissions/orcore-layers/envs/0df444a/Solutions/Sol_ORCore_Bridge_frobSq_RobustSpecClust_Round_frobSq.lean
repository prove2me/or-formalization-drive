-- Prove2me | solution 1 for ORCore.Bridge.frobSq.RobustSpecClust_Round_frobSq

import Mathlib
import Definitions.Def_RobustSpecClust_Round_Setting
import Definitions.Def_ORCore_L0_frobSq

open Matrix

theorem solution {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ) :
    _root_.RobustSpecClust.Round.frobSq A = ORCore.frobSq A :=
  rfl
