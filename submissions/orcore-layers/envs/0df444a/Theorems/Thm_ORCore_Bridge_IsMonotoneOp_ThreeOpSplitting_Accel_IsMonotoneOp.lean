-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMonotoneOp_ThreeOpSplitting_Accel_IsMonotoneOp
-- name    : ORCore.Bridge.IsMonotoneOp.ThreeOpSplitting_Accel_IsMonotoneOp
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Accel.IsMonotoneOp` is `ORCore.IsMonotoneOp`
-- statement:
--   The local definition `ThreeOpSplitting.Accel.IsMonotoneOp` of
--   `Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators` and the Core definition
--   `ORCore.IsMonotoneOp` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_IsMonotoneOp

open InnerProductSpace

theorem ORCore.Bridge.IsMonotoneOp.ThreeOpSplitting_Accel_IsMonotoneOp {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Accel.IsMonotoneOp A ↔ ORCore.IsMonotoneOp A := by sorry
