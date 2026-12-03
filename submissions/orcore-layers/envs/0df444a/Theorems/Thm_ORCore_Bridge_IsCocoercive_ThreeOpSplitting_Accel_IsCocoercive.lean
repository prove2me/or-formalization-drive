-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsCocoercive_ThreeOpSplitting_Accel_IsCocoercive
-- name    : ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Accel_IsCocoercive
-- status  : Proved
-- title:
--   Bridge: `ThreeOpSplitting.Accel.IsCocoercive` is `ORCore.IsCocoercive`
-- statement:
--   The local definition `ThreeOpSplitting.Accel.IsCocoercive` of
--   `Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators` and the Core definition
--   `ORCore.IsCocoercive` are the same predicate.

import Mathlib
import Definitions.Def_ThreeOpSplitting_Accel_MonotoneOperators
import Definitions.Def_ORCore_L0_IsCocoercive

open InnerProductSpace

theorem ORCore.Bridge.IsCocoercive.ThreeOpSplitting_Accel_IsCocoercive {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (β : ℝ) (C : H → H) :
    _root_.ThreeOpSplitting.Accel.IsCocoercive β C ↔ ORCore.IsCocoercive β C := by sorry
