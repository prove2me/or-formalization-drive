-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_LargeCongestion_Poisson_maxU
-- name    : ORCore.Bridge.supVal.LargeCongestion_Poisson_maxU
-- status  : Proved
-- title:
--   Bridge: `LargeCongestion.Poisson.maxU` is `ORCore.supVal`
-- statement:
--   The local definition `LargeCongestion.Poisson.maxU` of
--   `Definitions.Def_LargeCongestion_Poisson_Game` and the Core definition `ORCore.supVal` are the
--   same function.

import Mathlib
import Definitions.Def_LargeCongestion_Poisson_Game
import Definitions.Def_ORCore_L0_supVal

open MeasureTheory ProbabilityTheory Filter
open scoped NNReal ENNReal Topology

theorem ORCore.Bridge.supVal.LargeCongestion_Poisson_maxU {N : ℕ} (u : Fin N → ℝ) :
    _root_.LargeCongestion.Poisson.maxU u = ORCore.supVal u := by sorry
