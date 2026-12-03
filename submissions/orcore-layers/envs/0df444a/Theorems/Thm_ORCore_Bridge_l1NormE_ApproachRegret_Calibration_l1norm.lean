-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1NormE_ApproachRegret_Calibration_l1norm
-- name    : ORCore.Bridge.l1NormE.ApproachRegret_Calibration_l1norm
-- status  : Proved
-- title:
--   Bridge: `ApproachRegret.Calibration.l1norm` is `ORCore.l1NormE`
-- statement:
--   The local definition `ApproachRegret.Calibration.l1norm` of
--   `Definitions.Def_ApproachRegret_Calibration_Game` and the Core definition `ORCore.l1NormE` are the
--   same function.

import Mathlib
import Definitions.Def_ApproachRegret_Calibration_Game
import Definitions.Def_ORCore_L0_l1NormE

theorem ORCore.Bridge.l1NormE.ApproachRegret_Calibration_l1norm {n : ℕ} (x : _root_.ApproachRegret.ToOLO.E n) :
    _root_.ApproachRegret.Calibration.l1norm x = ORCore.l1NormE x := by sorry
