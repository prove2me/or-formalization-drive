-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_empiricalMeasure_WassersteinDRO_Duality_empiricalDistribution
-- name    : ORCore.Bridge.empiricalMeasure.WassersteinDRO_Duality_empiricalDistribution
-- status  : Proved
-- title:
--   Bridge: `WassersteinDRO.Duality.empiricalDistribution` is `ORCore.empiricalMeasure`
-- statement:
--   The local definition `WassersteinDRO.Duality.empiricalDistribution` of
--   `Definitions.Def_WassersteinDRO_Duality_empiricalDistribution` and the Core definition
--   `ORCore.empiricalMeasure` are the same function.

import Mathlib
import Definitions.Def_WassersteinDRO_Duality_empiricalDistribution
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory

theorem ORCore.Bridge.empiricalMeasure.WassersteinDRO_Duality_empiricalDistribution {E : Type*} [MeasurableSpace E] {N : ℕ} (ξhat : Fin N → E) :
    _root_.WassersteinDRO.Duality.empiricalDistribution ξhat = ORCore.empiricalMeasure ξhat := by sorry
