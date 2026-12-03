-- Prove2me | solution 1 for ORCore.integral_toMeasure

import Mathlib
import Definitions.Def_ORCore_L0_dot
import Definitions.Def_ORCore_L0_toMeasure

theorem solution
    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (p f : α → ℝ)
    (hp : ∀ a, 0 ≤ p a) :
    ∫ a, f a ∂(ORCore.toMeasure p) = ORCore.dot p f :=
  by
  unfold ORCore.toMeasure ORCore.dot
  rw [MeasureTheory.integral_finsetSum_measure]
  · refine Finset.sum_congr rfl fun a _ => ?_
    rw [MeasureTheory.integral_smul_measure, MeasureTheory.integral_dirac, ENNReal.toReal_ofReal (hp a), smul_eq_mul]
  · intro a _
    exact (MeasureTheory.Integrable.of_finite).smul_measure ENNReal.ofReal_ne_top
