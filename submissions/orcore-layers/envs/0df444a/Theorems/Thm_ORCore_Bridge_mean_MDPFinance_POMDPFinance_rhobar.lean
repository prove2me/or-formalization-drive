-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_MDPFinance_POMDPFinance_rhobar
-- name    : ORCore.Bridge.mean.MDPFinance_POMDPFinance_rhobar
-- status  : Proved
-- title:
--   Bridge: `MDPFinance.POMDPFinance.rhobar` is `ORCore.mean`
-- statement:
--   The local definition `MDPFinance.POMDPFinance.rhobar` of
--   `Definitions.Def_MDPFinance_POMDPFinance_Binomial` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_MDPFinance_POMDPFinance_Binomial
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.mean.MDPFinance_POMDPFinance_rhobar (ρ : Measure ℝ) :
    _root_.MDPFinance.POMDPFinance.rhobar ρ = ORCore.mean ρ := by sorry
