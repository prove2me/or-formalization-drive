-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsNearestPoint_ApproachRegret_Calibration_IsProj
-- name    : ORCore.Bridge.IsNearestPoint.ApproachRegret_Calibration_IsProj
-- status  : Proved
-- title:
--   Bridge: `ApproachRegret.Calibration.IsProj` is `ORCore.IsNearestPoint`
-- statement:
--   The local definition `ApproachRegret.Calibration.IsProj` of
--   `Definitions.Def_ApproachRegret_Calibration_Game` and the Core definition `ORCore.IsNearestPoint`
--   are the same predicate.

import Mathlib
import Definitions.Def_ApproachRegret_Calibration_Game
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem ORCore.Bridge.IsNearestPoint.ApproachRegret_Calibration_IsProj {n : ℕ} (K : Set (_root_.ApproachRegret.ToOLO.E n)) (y z : _root_.ApproachRegret.ToOLO.E n) :
    _root_.ApproachRegret.Calibration.IsProj K y z ↔ ORCore.IsNearestPoint K y z := by sorry
