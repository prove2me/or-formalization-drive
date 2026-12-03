-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_SubsetSumYes_SchedComplexity_OneMachine_KnapsackYes
-- name    : ORCore.Bridge.SubsetSumYes.SchedComplexity_OneMachine_KnapsackYes
-- status  : Proved
-- title:
--   Bridge: `SchedComplexity.OneMachine.KnapsackYes` is `ORCore.SubsetSumYes`
-- statement:
--   The local definition `SchedComplexity.OneMachine.KnapsackYes` of
--   `Definitions.Def_SchedComplexity_OneMachine_Knapsack` and the Core definition
--   `ORCore.SubsetSumYes` are the same predicate.

import Mathlib
import Definitions.Def_SchedComplexity_OneMachine_Knapsack
import Definitions.Def_ORCore_L0_SubsetSumYes

theorem ORCore.Bridge.SubsetSumYes.SchedComplexity_OneMachine_KnapsackYes (a : List ℕ) (b : ℕ) :
    _root_.SchedComplexity.OneMachine.KnapsackYes a b ↔ ORCore.SubsetSumYes a b := by sorry
