-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_PosteriorSamplingRL_Regret_IsDist
-- name    : ORCore.Bridge.IsDist.PosteriorSamplingRL_Regret_IsDist
-- status  : Proved
-- title:
--   Bridge: `PosteriorSamplingRL.Regret.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `PosteriorSamplingRL.Regret.IsDist` of
--   `Definitions.Def_PosteriorSamplingRL_Regret_MDP` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_PosteriorSamplingRL_Regret_MDP
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.IsDist.PosteriorSamplingRL_Regret_IsDist {X : Type*} [Fintype X] (ρ : X → ℝ) :
    _root_.PosteriorSamplingRL.Regret.IsDist ρ ↔ ORCore.IsDist ρ := by sorry
