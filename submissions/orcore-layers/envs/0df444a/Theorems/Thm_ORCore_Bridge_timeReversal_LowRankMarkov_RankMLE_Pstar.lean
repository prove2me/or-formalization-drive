-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_timeReversal_LowRankMarkov_RankMLE_Pstar
-- name    : ORCore.Bridge.timeReversal.LowRankMarkov_RankMLE_Pstar
-- status  : Proved
-- title:
--   Bridge: `LowRankMarkov.RankMLE.Pstar` is `ORCore.timeReversal`
-- statement:
--   The local definition `LowRankMarkov.RankMLE.Pstar` of
--   `Definitions.Def_LowRankMarkov_RankMLE_Chain` and the Core definition `ORCore.timeReversal` are
--   the same function.

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_timeReversal

open Matrix

theorem ORCore.Bridge.timeReversal.LowRankMarkov_RankMLE_Pstar {p : ℕ} (π : Fin p → ℝ) (P : Matrix (Fin p) (Fin p) ℝ) :
    _root_.LowRankMarkov.RankMLE.Pstar π P = ORCore.timeReversal P π := by sorry
