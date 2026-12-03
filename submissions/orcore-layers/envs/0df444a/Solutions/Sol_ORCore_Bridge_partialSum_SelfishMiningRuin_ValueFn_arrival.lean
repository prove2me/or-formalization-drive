-- Prove2me | solution 1 for ORCore.Bridge.partialSum.SelfishMiningRuin_ValueFn_arrival

import Mathlib
import Definitions.Def_SelfishMiningRuin_ValueFn_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem solution {Ω : Type*} (W : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SelfishMiningRuin.ValueFn.arrival W n ω = ORCore.partialSum W n ω :=
  rfl
