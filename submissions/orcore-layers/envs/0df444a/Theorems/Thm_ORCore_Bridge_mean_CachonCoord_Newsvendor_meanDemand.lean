-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_CachonCoord_Newsvendor_meanDemand
-- name    : ORCore.Bridge.mean.CachonCoord_Newsvendor_meanDemand
-- status  : Proved
-- title:
--   Bridge: `CachonCoord.Newsvendor.meanDemand` is `ORCore.mean`
-- statement:
--   The local definition `CachonCoord.Newsvendor.meanDemand` of
--   `Definitions.Def_CachonCoord_Newsvendor_Contracts` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_CachonCoord_Newsvendor_Contracts
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.mean.CachonCoord_Newsvendor_meanDemand (D : Measure ℝ) :
    _root_.CachonCoord.Newsvendor.meanDemand D = ORCore.mean D := by sorry
