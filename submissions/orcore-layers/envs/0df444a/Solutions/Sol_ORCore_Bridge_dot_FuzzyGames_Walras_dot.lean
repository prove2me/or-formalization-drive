-- Prove2me | solution 1 for ORCore.Bridge.dot.FuzzyGames_Walras_dot

import Mathlib
import Definitions.Def_FuzzyGames_Walras_Basic
import Definitions.Def_ORCore_L0_dot

open Set Pointwise

theorem solution {l : ℕ} (p y : Fin l → ℝ) :
    _root_.FuzzyGames.Walras.dot p y = ORCore.dot p y :=
  rfl
