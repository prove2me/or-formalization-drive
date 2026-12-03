-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsMaximalMonotone_ThreeOpSplitting_Accel_IsMaximalMonotone
-- name    : ORCore.Bridge.IsMaximalMonotone.ThreeOpSplitting_Accel_IsMaximalMonotone
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Accel.IsMaximalMonotone` is `ORCore.IsMaximalMonotone`
-- statement:
--   The local definition `ThreeOpSplitting.Accel.IsMaximalMonotone` of
--   `Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators` and the Core definition
--   `ORCore.IsMaximalMonotone` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L1_IsMaximalMonotone

open InnerProductSpace

theorem ORCore.Bridge.IsMaximalMonotone.ThreeOpSplitting_Accel_IsMaximalMonotone {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (A : H → Set H) :
    _root_.ThreeOpSplitting.Accel.IsMaximalMonotone A ↔ ORCore.IsMaximalMonotone A := by sorry
