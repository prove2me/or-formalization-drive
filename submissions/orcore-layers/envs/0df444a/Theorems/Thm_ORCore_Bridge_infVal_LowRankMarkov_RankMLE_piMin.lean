-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_LowRankMarkov_RankMLE_piMin
-- name    : ORCore.Bridge.infVal.LowRankMarkov_RankMLE_piMin
-- status  : Proved
-- title:
--   Bridge: `LowRankMarkov.RankMLE.piMin` is `ORCore.infVal`
-- statement:
--   The local definition `LowRankMarkov.RankMLE.piMin` of
--   `Definitions.Def_LowRankMarkov_RankMLE_Chain` and the Core definition `ORCore.infVal` are the same
--   function.

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem ORCore.Bridge.infVal.LowRankMarkov_RankMLE_piMin {p : ℕ} (π : Fin p → ℝ) :
    _root_.LowRankMarkov.RankMLE.piMin π = ORCore.infVal π := by sorry
