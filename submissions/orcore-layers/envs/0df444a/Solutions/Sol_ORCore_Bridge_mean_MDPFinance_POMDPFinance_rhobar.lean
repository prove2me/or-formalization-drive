-- Prove2me | solution 1 for ORCore.Bridge.mean.MDPFinance_POMDPFinance_rhobar

import Mathlib
import Definitions.Def_MDPFinance_POMDPFinance_Binomial
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem solution (ρ : Measure ℝ) :
    _root_.MDPFinance.POMDPFinance.rhobar ρ = ORCore.mean ρ :=
  rfl
