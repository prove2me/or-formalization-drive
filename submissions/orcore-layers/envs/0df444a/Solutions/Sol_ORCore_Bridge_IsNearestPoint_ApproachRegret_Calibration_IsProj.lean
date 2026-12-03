-- Prove2me | solution 1 for ORCore.Bridge.IsNearestPoint.ApproachRegret_Calibration_IsProj

import Mathlib
import Definitions.Def_ApproachRegret_Calibration_Game
import Definitions.Def_ORCore_L0_IsNearestPoint

theorem solution {n : ℕ} (K : Set (_root_.ApproachRegret.ToOLO.E n)) (y z : _root_.ApproachRegret.ToOLO.E n) :
    _root_.ApproachRegret.Calibration.IsProj K y z ↔ ORCore.IsNearestPoint K y z :=
  Iff.rfl
