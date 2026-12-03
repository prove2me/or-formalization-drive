-- Prove2me | solution 1 for ORCore.Bridge.supVal.LargeCongestion_Poisson_maxU

import Mathlib
import Definitions.Def_LargeCongestion_Poisson_Game
import Definitions.Def_ORCore_L0_supVal

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology

theorem solution {N : ℕ} (u : Fin N → ℝ) :
    _root_.LargeCongestion.Poisson.maxU u = ORCore.supVal u :=
  rfl
