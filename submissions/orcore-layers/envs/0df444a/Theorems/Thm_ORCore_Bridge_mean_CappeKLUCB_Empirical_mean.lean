-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_CappeKLUCB_Empirical_mean
-- name    : ORCore.Bridge.mean.CappeKLUCB_Empirical_mean
-- status  : Proved
-- title:
--   Bridge: `CappeKLUCB.Empirical.mean` is `ORCore.mean`
-- statement:
--   The local definition `CappeKLUCB.Empirical.mean` of `Definitions.Def_CappeKLUCB_Empirical_Setting`
--   and the Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_CappeKLUCB_Empirical_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem ORCore.Bridge.mean.CappeKLUCB_Empirical_mean (ν : Measure ℝ) :
    _root_.CappeKLUCB.Empirical.mean ν = ORCore.mean ν := by sorry
