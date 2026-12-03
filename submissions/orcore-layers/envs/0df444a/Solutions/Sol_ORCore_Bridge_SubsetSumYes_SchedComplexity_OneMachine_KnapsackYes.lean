-- Prove2me | solution 1 for ORCore.Bridge.SubsetSumYes.SchedComplexity_OneMachine_KnapsackYes

import Mathlib
import Definitions.Def_SchedComplexity_OneMachine_Knapsack
import Definitions.Def_ORCore_L0_SubsetSumYes

theorem solution (a : List ℕ) (b : ℕ) :
    _root_.SchedComplexity.OneMachine.KnapsackYes a b ↔ ORCore.SubsetSumYes a b :=
  Iff.rfl
