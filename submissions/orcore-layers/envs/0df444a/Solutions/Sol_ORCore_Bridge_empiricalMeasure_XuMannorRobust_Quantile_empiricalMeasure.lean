-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.XuMannorRobust_Quantile_empiricalMeasure

import Mathlib
import Definitions.Def_XuMannorRobust_Quantile_LossQuantile
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem solution {Z : Type*} [MeasurableSpace Z] {n : ℕ} (s : Fin n → Z) :
    _root_.XuMannorRobust.Quantile.empiricalMeasure s = ORCore.empiricalMeasure s :=
  rfl
