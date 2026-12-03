-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.FuzzyGames_NTUCore_coal

import Mathlib
import Definitions.Def_FuzzyGames_NTUCore_Basic
import Definitions.Def_ORCore_L0_indicatorVec

open Set Finset Pointwise

theorem solution {n : ℕ} (A : Finset (Fin n)) :
    _root_.FuzzyGames.NTUCore.coal A = ORCore.indicatorVec A :=
  rfl
