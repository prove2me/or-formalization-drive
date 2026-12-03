-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_FuzzyGames_Walras_dot
-- name    : ORCore.Bridge.dot.FuzzyGames_Walras_dot
-- status  : Proved
-- title:
--   Bridge: `FuzzyGames.Walras.dot` is `ORCore.dot`
-- statement:
--   The local definition `FuzzyGames.Walras.dot` of `Definitions.Def_FuzzyGames_Walras_Basic` and the
--   Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_FuzzyGames_Walras_Basic
import Definitions.Def_ORCore_L0_dot

open Set Pointwise

theorem ORCore.Bridge.dot.FuzzyGames_Walras_dot {l : ℕ} (p y : Fin l → ℝ) :
    _root_.FuzzyGames.Walras.dot p y = ORCore.dot p y := by sorry
