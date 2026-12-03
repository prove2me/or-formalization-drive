-- Prove2me | solution 1 for ORCore.Bridge.dot.DROCalibration_Sensitivity_wMean

import Mathlib
import Definitions.Def_DROCalibration_Sensitivity_Setting
import Definitions.Def_ORCore_L0_dot

theorem solution {n : ℕ} (p f : Fin n → ℝ) :
    _root_.DROCalibration.Sensitivity.wMean p f = ORCore.dot p f :=
  rfl
