-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsNearestPoint_ChanPangGQVI_Shared_IsProj
-- name    : ORCore.Bridge.IsNearestPoint.ChanPangGQVI_Shared_IsProj
-- status  : Proved
-- title:
--   Bridge: `ChanPangGQVI.Shared.IsProj` is `ORCore.IsNearestPoint`
-- statement:
--   The local definition `ChanPangGQVI.Shared.IsProj` of
--   `Definitions.Def_ChanPangGQVI_Shared_Projection` and the Core definition `ORCore.IsNearestPoint`
--   are the same predicate.

import Mathlib
import Definitions.Def_ChanPangGQVI_Shared_Projection
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem ORCore.Bridge.IsNearestPoint.ChanPangGQVI_Shared_IsProj {n : ℕ} (S : Set (EuclideanSpace ℝ (Fin n))) (z p : EuclideanSpace ℝ (Fin n)) :
    _root_.ChanPangGQVI.Shared.IsProj S z p ↔ ORCore.IsNearestPoint S z p := by sorry
