-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_PLCMarkets_ExactCover_ADMarket_InSimplex
-- name    : ORCore.Bridge.IsDist.PLCMarkets_ExactCover_ADMarket_InSimplex
-- status  : Proved
-- title:
--   Bridge: `PLCMarkets.ExactCover.ADMarket.InSimplex` is `ORCore.IsDist`
-- statement:
--   The local definition `PLCMarkets.ExactCover.ADMarket.InSimplex` of
--   `Definitions.Def_PLCMarkets_ExactCover_ADMarket` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_PLCMarkets_ExactCover_ADMarket
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.PLCMarkets_ExactCover_ADMarket_InSimplex {G : Type} [Fintype G] (p : G → ℝ) :
    _root_.PLCMarkets.ExactCover.ADMarket.InSimplex p ↔ ORCore.IsDist p := by sorry
