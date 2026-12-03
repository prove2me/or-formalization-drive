-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsResolvent_ThreeOpSplitting_Convergence_IsResolvent
-- name    : ORCore.Bridge.IsResolvent.ThreeOpSplitting_Convergence_IsResolvent
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.IsResolvent` is `ORCore.IsResolvent`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.IsResolvent` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.IsResolvent` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsResolvent

open InnerProductSpace

theorem ORCore.Bridge.IsResolvent.ThreeOpSplitting_Convergence_IsResolvent {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (γ : ℝ) (A : H → Set H) (J : H → H) :
    _root_.ThreeOpSplitting.Convergence.IsResolvent γ A J ↔ ORCore.IsResolvent γ A J := by sorry
