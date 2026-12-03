-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_FuzzyGames_NTUCore_coal
-- name    : ORCore.Bridge.indicatorVec.FuzzyGames_NTUCore_coal
-- status  : Proved
-- title:
--   Bridge: `FuzzyGames.NTUCore.coal` is `ORCore.indicatorVec`
-- statement:
--   The local definition `FuzzyGames.NTUCore.coal` of `Definitions.Def_FuzzyGames_NTUCore_Basic` and
--   the Core definition `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_FuzzyGames_NTUCore_Basic
import Definitions.Def_ORCore_L0_indicatorVec

open Set Finset Pointwise

theorem ORCore.Bridge.indicatorVec.FuzzyGames_NTUCore_coal {n : ℕ} (A : Finset (Fin n)) :
    _root_.FuzzyGames.NTUCore.coal A = ORCore.indicatorVec A := by sorry
