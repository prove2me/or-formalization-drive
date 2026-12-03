-- Prove2me | solution 1 for ORCore.Bridge.partialSum.CalibratedCE_Forecast_Nw

import Mathlib
import Definitions.Def_CalibratedCE_Forecast_FracCalib
import Definitions.Def_ORCore_L0_partialSum

theorem solution {k : ℕ} (w : ℕ → Fin k → ℝ) (T : ℕ) (i : Fin k) :
    _root_.CalibratedCE.Forecast.Nw w T i = ORCore.partialSum w T i :=
  rfl
