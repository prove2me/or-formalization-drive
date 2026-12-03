-- Prove2me | solution 1 for ORCore.isMarkovKernel_toKernel

import Mathlib
import Definitions.Def_ORCore_L0_IsStochastic
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_toMeasure
import Definitions.Def_ORCore_L1_toKernel
import Theorems.Thm_ORCore_isProbabilityMeasure_toMeasure

theorem solution
    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (P : α → α → ℝ)
    (hP : ORCore.IsStochastic P) :
    ProbabilityTheory.IsMarkovKernel (ORCore.toKernel P) :=
  ⟨fun a => by
    change MeasureTheory.IsProbabilityMeasure (ORCore.toMeasure (P a))
    exact ORCore.isProbabilityMeasure_toMeasure (P a) ⟨hP.1 a, hP.2 a⟩⟩
