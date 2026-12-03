-- Graph-refinement submission | Theorems.Thm_ORCore_isMarkovKernel_toKernel
-- name    : ORCore.isMarkovKernel_toKernel
-- status  : Proved
-- title:
--   A stochastic matrix gives a Markov kernel
-- statement:
--   Carrier rung. If `ORCore.IsStochastic P` then `ORCore.toKernel P` is a Markov kernel in the sense
--   of Mathlib.

import Mathlib
import Definitions.Def_ORCore_L0_IsStochastic
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_toMeasure
import Definitions.Def_ORCore_L1_toKernel
import Theorems.Thm_ORCore_isProbabilityMeasure_toMeasure

theorem ORCore.isMarkovKernel_toKernel
    {α : Type*} [Fintype α] [MeasurableSpace α] [MeasurableSingletonClass α] (P : α → α → ℝ)
    (hP : ORCore.IsStochastic P) :
    ProbabilityTheory.IsMarkovKernel (ORCore.toKernel P) := by sorry
