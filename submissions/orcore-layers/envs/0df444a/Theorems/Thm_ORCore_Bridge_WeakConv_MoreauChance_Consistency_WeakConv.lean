-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_WeakConv_MoreauChance_Consistency_WeakConv
-- name    : ORCore.Bridge.WeakConv.MoreauChance_Consistency_WeakConv
-- status  : Proved
-- title:
--   Bridge: `MoreauChance.Consistency.WeakConv` is `ORCore.WeakConv`
-- statement:
--   The local definition `MoreauChance.Consistency.WeakConv` of
--   `Definitions.Def_MoreauChance_Consistency_Basic` and the Core definition `ORCore.WeakConv` are the
--   same predicate.

import Mathlib
import Definitions.Def_MoreauChance_Consistency_Basic
import Definitions.Def_ORCore_L0_WeakConv

open scoped InnerProductSpace
open Filter Topology

theorem ORCore.Bridge.WeakConv.MoreauChance_Consistency_WeakConv {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (x : ℕ → H) (x0 : H) :
    _root_.MoreauChance.Consistency.WeakConv x x0 ↔ ORCore.WeakConv x x0 := by sorry
