-- Prove2me | solution 1 for ORCore.Bridge.WeakConv.MoreauChance_Consistency_WeakConv

import Mathlib
import Definitions.Def_MoreauChance_Consistency_Basic
import Definitions.Def_ORCore_L0_WeakConv

open scoped InnerProductSpace
open Filter Topology

theorem solution {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (x : ℕ → H) (x0 : H) :
    _root_.MoreauChance.Consistency.WeakConv x x0 ↔ ORCore.WeakConv x x0 :=
  Iff.rfl
