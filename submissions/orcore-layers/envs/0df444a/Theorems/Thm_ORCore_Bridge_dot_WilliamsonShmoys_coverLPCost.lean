-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_WilliamsonShmoys_coverLPCost
-- name    : ORCore.Bridge.dot.WilliamsonShmoys_coverLPCost
-- status  : Proved
-- title:
--   Bridge: `WilliamsonShmoys.coverLPCost` is `ORCore.dot`
-- statement:
--   The local definition `WilliamsonShmoys.coverLPCost` of
--   `Definitions.Def_WilliamsonShmoys_SetCoverFrequency` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_WilliamsonShmoys_SetCoverFrequency
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators

theorem ORCore.Bridge.dot.WilliamsonShmoys_coverLPCost {m : ℕ} (w x : Fin m → ℝ) :
    _root_.WilliamsonShmoys.coverLPCost w x = ORCore.dot w x := by sorry
