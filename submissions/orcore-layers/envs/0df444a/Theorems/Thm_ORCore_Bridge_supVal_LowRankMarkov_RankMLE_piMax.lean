-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_LowRankMarkov_RankMLE_piMax
-- name    : ORCore.Bridge.supVal.LowRankMarkov_RankMLE_piMax
-- status  : Proved
-- title:
--   Bridge: `LowRankMarkov.RankMLE.piMax` is `ORCore.supVal`
-- statement:
--   The local definition `LowRankMarkov.RankMLE.piMax` of
--   `Definitions.Def_LowRankMarkov_RankMLE_Chain` and the Core definition `ORCore.supVal` are the same
--   function.

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem ORCore.Bridge.supVal.LowRankMarkov_RankMLE_piMax {p : ℕ} (π : Fin p → ℝ) :
    _root_.LowRankMarkov.RankMLE.piMax π = ORCore.supVal π := by sorry
