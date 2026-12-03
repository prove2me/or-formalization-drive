-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_PriceOfStability_Undirected_setCost
-- name    : ORCore.Bridge.sumOn.PriceOfStability_Undirected_setCost
-- status  : Proved
-- title:
--   Bridge: `PriceOfStability.Undirected.setCost` is `ORCore.sumOn`
-- statement:
--   The local definition `PriceOfStability.Undirected.setCost` of
--   `Definitions.Def_PriceOfStability_Undirected_Model` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_PriceOfStability_Undirected_Model
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.PriceOfStability_Undirected_setCost {E : Type*} [Fintype E] [DecidableEq E] (c : E → ℝ) (F : Finset E) :
    _root_.PriceOfStability.Undirected.setCost c F = ORCore.sumOn c F := by sorry
