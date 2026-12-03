-- Prove2me | solution 1 for ORCore.Bridge.maxVal.SamuelCahnProphet_IID_maxV

import Mathlib
import Definitions.Def_SamuelCahnProphet_IID_Setting
import Definitions.Def_ORCore_L0_maxVal

open MeasureTheory

theorem solution {n : ℕ} [NeZero n] (x : Fin n → ℝ) :
    _root_.SamuelCahnProphet.IID.maxV x = ORCore.maxVal x :=
  rfl
