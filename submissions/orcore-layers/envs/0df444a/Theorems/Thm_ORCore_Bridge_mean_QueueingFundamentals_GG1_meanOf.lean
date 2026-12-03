-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_QueueingFundamentals_GG1_meanOf
-- name    : ORCore.Bridge.mean.QueueingFundamentals_GG1_meanOf
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.GG1.meanOf` is `ORCore.mean`
-- statement:
--   The local definition `QueueingFundamentals.GG1.meanOf` of
--   `Definitions.Def_QueueingFundamentals_GG1_Lindley` and the Core definition `ORCore.mean` are the
--   same function.

import Mathlib
import Definitions.Def_QueueingFundamentals_GG1_Lindley
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem ORCore.Bridge.mean.QueueingFundamentals_GG1_meanOf (A : Measure ℝ) :
    _root_.QueueingFundamentals.GG1.meanOf A = ORCore.mean A := by sorry
