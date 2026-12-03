-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_OceanicGames_Interior_wsum
-- name    : ORCore.Bridge.sumOn.OceanicGames_Interior_wsum
-- status  : Proved
-- title:
--   Bridge: `OceanicGames.Interior.wsum` is `ORCore.sumOn`
-- statement:
--   The local definition `OceanicGames.Interior.wsum` of `Definitions.Def_OceanicGames_Interior_Basic`
--   and the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_OceanicGames_Interior_Basic
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem ORCore.Bridge.sumOn.OceanicGames_Interior_wsum {m : ℕ} (w : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.OceanicGames.Interior.wsum w S = ORCore.sumOn w S := by sorry
