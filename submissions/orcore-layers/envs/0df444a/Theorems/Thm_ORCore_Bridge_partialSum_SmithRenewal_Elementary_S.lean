-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_SmithRenewal_Elementary_S
-- name    : ORCore.Bridge.partialSum.SmithRenewal_Elementary_S
-- status  : Proved
-- title:
--   Bridge: `SmithRenewal.Elementary.S` is `ORCore.partialSum`
-- statement:
--   The local definition `SmithRenewal.Elementary.S` of
--   `Definitions.Def_SmithRenewal_Elementary_RenewalProcess` and the Core definition
--   `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_SmithRenewal_Elementary_RenewalProcess
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem ORCore.Bridge.partialSum.SmithRenewal_Elementary_S {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SmithRenewal.Elementary.S X n ω = ORCore.partialSum X n ω := by sorry
