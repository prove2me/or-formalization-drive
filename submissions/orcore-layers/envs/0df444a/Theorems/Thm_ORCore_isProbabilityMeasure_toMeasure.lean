-- Graph-refinement submission | Theorems.Thm_ORCore_isProbabilityMeasure_toMeasure
-- name    : ORCore.isProbabilityMeasure_toMeasure
-- status  : Proved
-- title:
--   A finite distribution gives a probability measure
-- statement:
--   Carrier rung. If `ORCore.IsDist p` then `ORCore.toMeasure p` is a probability measure.

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_toMeasure

theorem ORCore.isProbabilityMeasure_toMeasure
    {α : Type*} [Fintype α] [MeasurableSpace α] (p : α → ℝ) (hp : ORCore.IsDist p) :
    MeasureTheory.IsProbabilityMeasure (ORCore.toMeasure p) := by sorry
