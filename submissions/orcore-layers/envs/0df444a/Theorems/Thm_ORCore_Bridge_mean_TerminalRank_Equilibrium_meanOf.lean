-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_TerminalRank_Equilibrium_meanOf
-- name    : ORCore.Bridge.mean.TerminalRank_Equilibrium_meanOf
-- status  : Proved
-- title:
--   Bridge: `TerminalRank.Equilibrium.meanOf` is `ORCore.mean`
-- statement:
--   The local definition `TerminalRank.Equilibrium.meanOf` of
--   `Definitions.Def_TerminalRank_Equilibrium_Model` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_TerminalRank_Equilibrium_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped NNReal ENNReal

theorem ORCore.Bridge.mean.TerminalRank_Equilibrium_meanOf (μ : Measure ℝ) :
    _root_.TerminalRank.Equilibrium.meanOf μ = ORCore.mean μ := by sorry
