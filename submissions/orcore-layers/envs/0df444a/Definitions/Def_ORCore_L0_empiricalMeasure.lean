-- Graph-refinement submission | Definitions.Def_ORCore_L0_empiricalMeasure
-- name    : ORCore_L0_empiricalMeasure
-- status  : Definition
-- title:
--   empiricalMeasure: the shared form of 9 local definitions (9 files, 15 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 9 definitions of the base
--   snapshot, written in 9 definition files under names such as `empirical`, `empiricalMeasure`,
--   `empMeasure`, `empiricalDistribution`. Text taken from
--   `WassersteinDRO.Duality.empiricalDistribution` in
--   `Definitions.Def_WassersteinDRO_Duality_empiricalDistribution`.

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- Shared form of 9 local definitions (`empirical`, `empiricalMeasure`, `empMeasure`, `empiricalDistribution`). -/
def empiricalMeasure {E : Type*} [MeasurableSpace E] {N : ℕ} (ξhat : Fin N → E) : Measure E :=
  (N : ENNReal)⁻¹ • ∑ i, Measure.dirac (ξhat i)

end

end ORCore
