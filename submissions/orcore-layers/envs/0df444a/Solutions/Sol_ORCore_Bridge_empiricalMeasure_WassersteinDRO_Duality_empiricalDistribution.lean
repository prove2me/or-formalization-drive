-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.WassersteinDRO_Duality_empiricalDistribution

import Mathlib
import Definitions.Def_WassersteinDRO_Duality_empiricalDistribution
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem solution {E : Type*} [MeasurableSpace E] {N : ℕ} (ξhat : Fin N → E) :
    _root_.WassersteinDRO.Duality.empiricalDistribution ξhat = ORCore.empiricalMeasure ξhat :=
  rfl
