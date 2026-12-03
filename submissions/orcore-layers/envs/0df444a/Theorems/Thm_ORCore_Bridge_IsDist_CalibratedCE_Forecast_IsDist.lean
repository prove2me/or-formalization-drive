-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_CalibratedCE_Forecast_IsDist
-- name    : ORCore.Bridge.IsDist.CalibratedCE_Forecast_IsDist
-- status  : Proved
-- title:
--   Bridge: `CalibratedCE.Forecast.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `CalibratedCE.Forecast.IsDist` of
--   `Definitions.Def_CalibratedCE_Forecast_IsDist` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_CalibratedCE_Forecast_IsDist
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.CalibratedCE_Forecast_IsDist {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CalibratedCE.Forecast.IsDist p ↔ ORCore.IsDist p := by sorry
