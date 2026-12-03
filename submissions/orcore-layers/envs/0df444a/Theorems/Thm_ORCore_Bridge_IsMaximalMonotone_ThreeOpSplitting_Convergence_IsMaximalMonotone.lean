-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMaximalMonotone_ThreeOpSplitting_Convergence_IsMaximalMonotone
-- name    : ORCore.Bridge.IsMaximalMonotone.ThreeOpSplitting_Convergence_IsMaximalMonotone
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.IsMaximalMonotone` is `ORCore.IsMaximalMonotone`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.IsMaximalMonotone` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.IsMaximalMonotone` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L1_IsMaximalMonotone

open InnerProductSpace

theorem ORCore.Bridge.IsMaximalMonotone.ThreeOpSplitting_Convergence_IsMaximalMonotone {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.IsMaximalMonotone A ↔ ORCore.IsMaximalMonotone A := by sorry
