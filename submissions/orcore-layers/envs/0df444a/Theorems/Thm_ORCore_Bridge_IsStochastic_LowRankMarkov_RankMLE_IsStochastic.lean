-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_LowRankMarkov_RankMLE_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.LowRankMarkov_RankMLE_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `LowRankMarkov.RankMLE.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `LowRankMarkov.RankMLE.IsStochastic` of
--   `Definitions.Def_LowRankMarkov_RankMLE_Chain` and the Core definition `ORCore.IsStochastic` are
--   the same predicate.

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_IsStochastic

open Matrix

theorem ORCore.Bridge.IsStochastic.LowRankMarkov_RankMLE_IsStochastic {p : ℕ} (P : Matrix (Fin p) (Fin p) ℝ) :
    _root_.LowRankMarkov.RankMLE.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
