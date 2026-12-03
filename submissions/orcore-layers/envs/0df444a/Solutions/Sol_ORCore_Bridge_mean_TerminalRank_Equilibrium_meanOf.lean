-- Prove2me | solution 1 for ORCore.Bridge.mean.TerminalRank_Equilibrium_meanOf

import Mathlib
import Definitions.Def_TerminalRank_Equilibrium_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal

theorem solution (μ : Measure ℝ) :
    _root_.TerminalRank.Equilibrium.meanOf μ = ORCore.mean μ :=
  rfl
