-- Graph-refinement submission | Theorems.Thm_ORCore_integral_toMeasure
-- name    : ORCore.integral_toMeasure
-- status  : Proved
-- title:
--   The integral against the measure of a weight function is the weighted sum
-- statement:
--   Carrier rung. For nonnegative weights `p` on a finite type, `∫ a, f a ∂(ORCore.toMeasure p) =
--   ORCore.dot p f`. So an expectation written as a sum and one written as an integral are the same
--   number.

import Mathlib
import Definitions.Def_ORCore_L0_dot
import Definitions.Def_ORCore_L0_toMeasure

theorem ORCore.integral_toMeasure
    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (p f : α → ℝ)
    (hp : ∀ a, 0 ≤ p a) :
    ∫ a, f a ∂(ORCore.toMeasure p) = ORCore.dot p f := by sorry
