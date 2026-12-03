-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.MinimaxWass_Smooth_empiricalMeasure

import Mathlib
import Definitions.Def_MinimaxWass_Smooth_Setting
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory
open scoped ENNReal NNReal

theorem solution {𝒵 : Type*} [MetricSpace 𝒵] [MeasurableSpace 𝒵] {n : ℕ} (ω : Fin n → 𝒵) :
    _root_.MinimaxWass.Smooth.empiricalMeasure ω = ORCore.empiricalMeasure ω :=
  rfl
