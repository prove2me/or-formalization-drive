-- Prove2me | solution 1 for ORCore.Bridge.IsDist.CalibratedCE_Forecast_IsDist

import Mathlib
import Definitions.Def_CalibratedCE_Forecast_IsDist
import Definitions.Def_ORCore_L0_IsDist

theorem solution {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CalibratedCE.Forecast.IsDist p ↔ ORCore.IsDist p :=
  Iff.rfl
