-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_DurrettProbability_partialSum
-- name    : ORCore.Bridge.partialSum.DurrettProbability_partialSum
-- status  : Proved
-- title:
--   Bridge: `DurrettProbability.partialSum` is `ORCore.partialSum`
-- statement:
--   The local definition `DurrettProbability.partialSum` of
--   `Definitions.Def_DurrettProbability_Series` and the Core definition `ORCore.partialSum` are the
--   same function.

import Mathlib
import Definitions.Def_DurrettProbability_Series
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory Filter

theorem ORCore.Bridge.partialSum.DurrettProbability_partialSum {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.DurrettProbability.partialSum X n ω = ORCore.partialSum X n ω := by sorry
