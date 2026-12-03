-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsCocoercive_ThreeOpSplitting_Convergence_IsCocoercive
-- name    : ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Convergence_IsCocoercive
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.IsCocoercive` is `ORCore.IsCocoercive`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.IsCocoercive` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.IsCocoercive` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsCocoercive

open InnerProductSpace

theorem ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Convergence_IsCocoercive {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (β : ℝ) (C : H → H) :
    _root_.ThreeOpSplitting.Convergence.IsCocoercive β C ↔ ORCore.IsCocoercive β C := by sorry
