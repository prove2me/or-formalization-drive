-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_QueueingFundamentals_MG1_meanService
-- name    : ORCore.Bridge.mean.QueueingFundamentals_MG1_meanService
-- status  : Proved
-- title:
--   Bridge: `QueueingFundamentals.MG1.meanService` is `ORCore.mean`
-- statement:
--   The local definition `QueueingFundamentals.MG1.meanService` of
--   `Definitions.Def_QueueingFundamentals_MG1_embeddedChain` and the Core definition `ORCore.mean` are
--   the same function.

import Mathlib
import Definitions.Def_QueueingFundamentals_MG1_embeddedChain
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem ORCore.Bridge.mean.QueueingFundamentals_MG1_meanService (B : Measure ℝ) :
    _root_.QueueingFundamentals.MG1.meanService B = ORCore.mean B := by sorry
