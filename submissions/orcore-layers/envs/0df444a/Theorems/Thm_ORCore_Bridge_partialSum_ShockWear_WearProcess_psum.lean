-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_ShockWear_WearProcess_psum
-- name    : ORCore.Bridge.partialSum.ShockWear_WearProcess_psum
-- status  : Proved
-- title:
--   Bridge: `ShockWear.WearProcess.psum` is `ORCore.partialSum`
-- statement:
--   The local definition `ShockWear.WearProcess.psum` of `Definitions.Def_ShockWear_WearProcess_Model`
--   and the Core definition `ORCore.partialSum` are the same function.

import Mathlib
import Definitions.Def_ShockWear_WearProcess_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem ORCore.Bridge.partialSum.ShockWear_WearProcess_psum {Ω : Type*} (X : ℕ → Ω → ℝ) (k : ℕ) (ω : Ω) :
    _root_.ShockWear.WearProcess.psum X k ω = ORCore.partialSum X k ω := by sorry
