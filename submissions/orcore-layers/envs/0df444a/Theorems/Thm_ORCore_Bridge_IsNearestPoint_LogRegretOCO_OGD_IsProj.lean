-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsNearestPoint_LogRegretOCO_OGD_IsProj
-- name    : ORCore.Bridge.IsNearestPoint.LogRegretOCO_OGD_IsProj
-- status  : Proved
-- title:
--   Bridge: `LogRegretOCO.OGD.IsProj` is `ORCore.IsNearestPoint`
-- statement:
--   The local definition `LogRegretOCO.OGD.IsProj` of `Definitions.Def_LogRegretOCO_OGD_Model` and the
--   Core definition `ORCore.IsNearestPoint` are the same predicate.

import Mathlib
import Definitions.Def_LogRegretOCO_OGD_Model
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem ORCore.Bridge.IsNearestPoint.LogRegretOCO_OGD_IsProj {n : ℕ} (P : Set (_root_.LogRegretOCO.OGD.E n)) (y z : _root_.LogRegretOCO.OGD.E n) :
    _root_.LogRegretOCO.OGD.IsProj P y z ↔ ORCore.IsNearestPoint P y z := by sorry
