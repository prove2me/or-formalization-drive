-- Prove2me | solution 1 for ORCore.Bridge.partialSum.DurrettProbability_partialSum

import Mathlib
import Definitions.Def_DurrettProbability_Series
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory Filter

theorem solution {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.DurrettProbability.partialSum X n ω = ORCore.partialSum X n ω :=
  rfl
