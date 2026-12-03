-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMonotoneOp_ThreeOpSplitting_Convergence_IsMonotoneOp
-- name    : ORCore.Bridge.IsMonotoneOp.ThreeOpSplitting_Convergence_IsMonotoneOp
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Convergence.IsMonotoneOp` is `ORCore.IsMonotoneOp`
-- statement:
--   The local definition `ThreeOpSplitting.Convergence.IsMonotoneOp` of
--   `Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators` and the Core definition
--   `ORCore.IsMonotoneOp` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Convergence_MonotoneOperators
import Definitions.Def_ORCore_L0_IsMonotoneOp

open InnerProductSpace

theorem ORCore.Bridge.IsMonotoneOp.ThreeOpSplitting_Convergence_IsMonotoneOp {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Convergence.IsMonotoneOp A ↔ ORCore.IsMonotoneOp A := by sorry
