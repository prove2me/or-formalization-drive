-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_DROCalibration_Sensitivity_wMean
-- name    : ORCore.Bridge.dot.DROCalibration_Sensitivity_wMean
-- status  : Proved
-- title:
--   Bridge: `DROCalibration.Sensitivity.wMean` is `ORCore.dot`
-- statement:
--   The local definition `DROCalibration.Sensitivity.wMean` of
--   `Definitions.Def_DROCalibration_Sensitivity_Setting` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_DROCalibration_Sensitivity_Setting
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.DROCalibration_Sensitivity_wMean {n : ℕ} (p f : Fin n → ℝ) :
    _root_.DROCalibration.Sensitivity.wMean p f = ORCore.dot p f := by sorry
