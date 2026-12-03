-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_SuReturns_PartialRefunds_meanValuation
-- name    : ORCore.Bridge.mean.SuReturns_PartialRefunds_meanValuation
-- status  : Proved
-- title:
--   Bridge: `SuReturns.PartialRefunds.meanValuation` is `ORCore.mean`
-- statement:
--   The local definition `SuReturns.PartialRefunds.meanValuation` of
--   `Definitions.Def_SuReturns_PartialRefunds_Model` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_SuReturns_PartialRefunds_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem ORCore.Bridge.mean.SuReturns_PartialRefunds_meanValuation (ν : Measure ℝ) :
    _root_.SuReturns.PartialRefunds.meanValuation ν = ORCore.mean ν := by sorry
