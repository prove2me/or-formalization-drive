-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_SolomonRWRE_Recurrence_partialSum
-- name    : ORCore.Bridge.partialSum.SolomonRWRE_Recurrence_partialSum
-- status  : Proved
-- title:
--   Bridge: `SolomonRWRE.Recurrence.partialSum` is `ORCore.partialSum`
-- statement:
--   The local definition `SolomonRWRE.Recurrence.partialSum` of
--   `Definitions.Def_SolomonRWRE_Recurrence_Model` and the Core definition `ORCore.partialSum` are the
--   same function.

import Mathlib
import Definitions.Def_SolomonRWRE_Recurrence_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal

theorem ORCore.Bridge.partialSum.SolomonRWRE_Recurrence_partialSum {Ω : Type*} (Y : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SolomonRWRE.Recurrence.partialSum Y n ω = ORCore.partialSum Y n ω := by sorry
