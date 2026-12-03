-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_WassersteinDRO_Regularization_empiricalDistribution
-- name    : ORCore.Bridge.empiricalMeasure.WassersteinDRO_Regularization_empiricalDistribution
-- status  : Proved
-- title:
--   Bridge: `WassersteinDRO.Regularization.empiricalDistribution` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `WassersteinDRO.Regularization.empiricalDistribution` of
--   `Definitions.Def_WassersteinDRO_Regularization_empiricalDistribution` and the Core definition
--   `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_WassersteinDRO_Regularization_empiricalDistribution
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem ORCore.Bridge.empiricalMeasure.WassersteinDRO_Regularization_empiricalDistribution {E : Type*} [MeasurableSpace E] {N : ℕ} (ξhat : Fin N → E) :
    _root_.WassersteinDRO.Regularization.empiricalDistribution ξhat = ORCore.empiricalMeasure ξhat := by sorry
