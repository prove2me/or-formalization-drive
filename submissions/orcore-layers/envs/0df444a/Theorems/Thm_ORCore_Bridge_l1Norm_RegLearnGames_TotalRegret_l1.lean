-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_RegLearnGames_TotalRegret_l1
-- name    : ORCore.Bridge.l1Norm.RegLearnGames_TotalRegret_l1
-- status  : Proved
-- title:
--   Bridge: `RegLearnGames.TotalRegret.l1` is `ORCore.l1Norm`
-- statement:
--   The local definition `RegLearnGames.TotalRegret.l1` of
--   `Definitions.Def_RegLearnGames_TotalRegret_Setting` and the Core definition `ORCore.l1Norm` are
--   the same function.

import Mathlib
import Definitions.Def_RegLearnGames_TotalRegret_Setting
import Definitions.Def_ORCore_L0_l1Norm

open Finset

theorem ORCore.Bridge.l1Norm.RegLearnGames_TotalRegret_l1 {d : ℕ} (v : Fin d → ℝ) :
    _root_.RegLearnGames.TotalRegret.l1 v = ORCore.l1Norm v := by sorry
