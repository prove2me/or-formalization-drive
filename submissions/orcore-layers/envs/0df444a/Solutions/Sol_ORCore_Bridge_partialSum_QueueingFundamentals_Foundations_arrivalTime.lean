-- Prove2me | solution 1 for ORCore.Bridge.partialSum.QueueingFundamentals_Foundations_arrivalTime

import Mathlib
import Definitions.Def_QueueingFundamentals_Foundations_ArrivalProcess
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory

theorem solution {Ω : Type*} (T : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.QueueingFundamentals.Foundations.arrivalTime T n ω = ORCore.partialSum T n ω :=
  rfl
