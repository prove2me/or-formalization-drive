-- Graph-refinement submission | Definitions.Def_ORCore_L0_toMeasure
-- name    : ORCore_L0_toMeasure
-- status  : Definition
-- title:
--   toMeasure: the measure of a finite weight function
-- statement:
--   Rung lemma support. A weight function $p$ on a finite type gives the measure $\sum_a
--   p(a)\,\delta_a$. Under this map the finite rung of a concept (weights, sums) becomes its measure
--   rung (measures, integrals).

import Mathlib

open MeasureTheory

namespace ORCore

noncomputable section

/-- The measure `∑ a, p a • δ_a` of a finite weight function. -/
def toMeasure {α : Type*} [Fintype α] [MeasurableSpace α] (p : α → ℝ) : Measure α :=
  ∑ a, ENNReal.ofReal (p a) • Measure.dirac a

end

end ORCore
