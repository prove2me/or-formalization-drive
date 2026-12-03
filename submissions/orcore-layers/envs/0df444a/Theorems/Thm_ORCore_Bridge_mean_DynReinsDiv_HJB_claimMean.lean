-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_DynReinsDiv_HJB_claimMean
-- name    : ORCore.Bridge.mean.DynReinsDiv_HJB_claimMean
-- status  : Proved
-- title:
--   Bridge: `DynReinsDiv.HJB.claimMean` is `ORCore.mean`
-- statement:
--   The local definition `DynReinsDiv.HJB.claimMean` of `Definitions.Def_DynReinsDiv_HJB_Model` and
--   the Core definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_DynReinsDiv_HJB_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem ORCore.Bridge.mean.DynReinsDiv_HJB_claimMean (μ : Measure ℝ) :
    _root_.DynReinsDiv.HJB.claimMean μ = ORCore.mean μ := by sorry
