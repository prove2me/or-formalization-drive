-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.ApproachRegret_Calibration_l1norm

import Mathlib
import Definitions.Def_ApproachRegret_Calibration_Game
import Definitions.Def_ORCore_L0_l1NormE

theorem solution {n : ℕ} (x : _root_.ApproachRegret.ToOLO.E n) :
    _root_.ApproachRegret.Calibration.l1norm x = ORCore.l1NormE x :=
  rfl
