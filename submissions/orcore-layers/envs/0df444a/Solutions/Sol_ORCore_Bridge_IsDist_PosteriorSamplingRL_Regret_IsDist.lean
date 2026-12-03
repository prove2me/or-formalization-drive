-- Prove2me | solution 1 for ORCore.Bridge.IsDist.PosteriorSamplingRL_Regret_IsDist

import Mathlib
import Definitions.Def_PosteriorSamplingRL_Regret_MDP
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory ProbabilityTheory

theorem solution {X : Type*} [Fintype X] (ρ : X → ℝ) :
    _root_.PosteriorSamplingRL.Regret.IsDist ρ ↔ ORCore.IsDist ρ :=
  Iff.rfl
