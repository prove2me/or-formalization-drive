-- Prove2me | solution 1 for ORCore.isProbabilityMeasure_toMeasure

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_toMeasure

theorem solution
    {α : Type*} [Fintype α] [MeasurableSpace α] (p : α → ℝ) (hp : ORCore.IsDist p) :
    MeasureTheory.IsProbabilityMeasure (ORCore.toMeasure p) :=
  by
  constructor
  simp only [ORCore.toMeasure, MeasureTheory.Measure.coe_finsetSum, MeasureTheory.Measure.coe_smul, Finset.sum_apply,
    Pi.smul_apply, MeasureTheory.measure_univ, smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_sum_of_nonneg fun a _ => hp.1 a, hp.2, ENNReal.ofReal_one]
