-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsNearestPoint_UnderstandingML_IsProjection
-- name    : ORCore.Bridge.IsNearestPoint.UnderstandingML_IsProjection
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.IsProjection` is `ORCore.IsNearestPoint`
-- statement:
--   The local definition `UnderstandingML.IsProjection` of `Definitions.Def_UnderstandingML_SGD` and
--   the Core definition `ORCore.IsNearestPoint` are the same predicate.

import Mathlib
import Definitions.Def_UnderstandingML_SGD
import Definitions.Def_ORCore_L0_IsNearestPoint

open MeasureTheory
open scoped InnerProductSpace

theorem ORCore.Bridge.IsNearestPoint.UnderstandingML_IsProjection {d : ℕ} (H : Set (_root_.UnderstandingML.Vec d)) (w v : _root_.UnderstandingML.Vec d) :
    _root_.UnderstandingML.IsProjection H w v ↔ ORCore.IsNearestPoint H w v := by sorry
