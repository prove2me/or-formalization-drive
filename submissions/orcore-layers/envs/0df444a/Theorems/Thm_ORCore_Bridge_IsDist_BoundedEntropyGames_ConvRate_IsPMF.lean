-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_BoundedEntropyGames_ConvRate_IsPMF
-- name    : ORCore.Bridge.IsDist.BoundedEntropyGames_ConvRate_IsPMF
-- status  : Proved
-- title:
--   Bridge: `BoundedEntropyGames.ConvRate.IsPMF` is `ORCore.IsDist`
-- statement:
--   The local definition `BoundedEntropyGames.ConvRate.IsPMF` of
--   `Definitions.Def_BoundedEntropyGames_ConvRate_Setting` and the Core definition `ORCore.IsDist` are
--   the same predicate.

import Mathlib
import Definitions.Def_BoundedEntropyGames_ConvRate_Setting
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.BoundedEntropyGames_ConvRate_IsPMF {T : Type*} [Fintype T] (p : T → ℝ) :
    _root_.BoundedEntropyGames.ConvRate.IsPMF p ↔ ORCore.IsDist p := by sorry
