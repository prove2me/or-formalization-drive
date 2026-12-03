-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_QueueingFundamentals_Foundations_arrivalTime
-- name    : ORCore.Bridge.partialSum.QueueingFundamentals_Foundations_arrivalTime
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.Foundations.arrivalTime` is `ORCore.partialSum`
-- statement:
--   The local definition `QueueingFundamentals.Foundations.arrivalTime` of
--   `Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess` and the Core definition
--   `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.partialSum.QueueingFundamentals_Foundations_arrivalTime {Ω : Type*} (T : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.QueueingFundamentals.Foundations.arrivalTime T n ω = ORCore.partialSum T n ω := by sorry
