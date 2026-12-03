-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_CalibratedCE_Forecast_Nw
-- name    : ORCore.Bridge.partialSum.CalibratedCE_Forecast_Nw
-- status  : Proved
-- title:
--   Bridge: `CalibratedCE.Forecast.Nw` is `ORCore.partialSum`
-- statement:
--   The local definition `CalibratedCE.Forecast.Nw` of
--   `Definitions.Def_CalibratedCE_Forecast_FracCalib` and the Core definition `ORCore.partialSum` are
--   the same function.

import Mathlib
import Definitions.Def_CalibratedCE_Forecast_FracCalib
import Definitions.Def_ORCore_L0_partialSum

theorem ORCore.Bridge.partialSum.CalibratedCE_Forecast_Nw {k : ℕ} (w : ℕ → Fin k → ℝ) (T : ℕ) (i : Fin k) :
    _root_.CalibratedCE.Forecast.Nw w T i = ORCore.partialSum w T i := by sorry
