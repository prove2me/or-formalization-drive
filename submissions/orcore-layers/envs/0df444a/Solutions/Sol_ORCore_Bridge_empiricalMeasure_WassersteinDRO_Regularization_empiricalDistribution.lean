-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.WassersteinDRO_Regularization_empiricalDistribution

import Mathlib
import Definitions.Def_WassersteinDRO_Regularization_empiricalDistribution
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem solution {E : Type*} [MeasurableSpace E] {N : ℕ} (ξhat : Fin N → E) :
    _root_.WassersteinDRO.Regularization.empiricalDistribution ξhat = ORCore.empiricalMeasure ξhat :=
  rfl
