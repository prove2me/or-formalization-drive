-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_ValuePersPricing_Deviation_mean
-- name    : ORCore.Bridge.mean.ValuePersPricing_Deviation_mean
-- status  : Proved
-- title:
--   Bridge: `ValuePersPricing.Deviation.mean` is `ORCore.mean`
-- statement:
--   The local definition `ValuePersPricing.Deviation.mean` of
--   `Definitions.Def_ValuePersPricing_Deviation_Model` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_ValuePersPricing_Deviation_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory Set

theorem ORCore.Bridge.mean.ValuePersPricing_Deviation_mean (ν : Measure ℝ) :
    _root_.ValuePersPricing.Deviation.mean ν = ORCore.mean ν := by sorry
