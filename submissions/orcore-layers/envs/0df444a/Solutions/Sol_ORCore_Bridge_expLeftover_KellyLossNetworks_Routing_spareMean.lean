-- Prove2me | solution 1 for ORCore.Bridge.expLeftover.KellyLossNetworks_Routing_spareMean

import Mathlib
import Definitions.Def_KellyLossNetworks_Routing_Model
import Definitions.Def_ORCore_L0_expLeftover

open MeasureTheory

theorem solution (μ : Measure ℝ) (C : ℝ) :
    _root_.KellyLossNetworks.Routing.spareMean μ C = ORCore.expLeftover μ C :=
  rfl
