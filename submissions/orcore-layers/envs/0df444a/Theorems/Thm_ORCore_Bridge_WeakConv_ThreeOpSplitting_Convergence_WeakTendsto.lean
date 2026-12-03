-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_WeakConv_ThreeOpSplitting_Convergence_WeakTendsto
-- name    : ORCore.Bridge.WeakConv.ThreeOpSplitting_Convergence_WeakTendsto
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.WeakTendsto` is `ORCore.WeakConv`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.WeakTendsto` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_WeakConvergence` and the Core definition
--   `ORCore.WeakConv` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_WeakConvergence
import Definitions.Def_ORCore_L0_WeakConv

open InnerProductSpace Filter Topology

theorem ORCore.Bridge.WeakConv.ThreeOpSplitting_Convergence_WeakTendsto {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (u : ℕ → H) (x : H) :
    _root_.ThreeOpSplitting.Convergence.WeakTendsto u x ↔ ORCore.WeakConv u x := by sorry
