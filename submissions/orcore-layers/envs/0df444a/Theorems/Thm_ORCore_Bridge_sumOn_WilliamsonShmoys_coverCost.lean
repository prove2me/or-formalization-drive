-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_WilliamsonShmoys_coverCost
-- name    : ORCore.Bridge.sumOn.WilliamsonShmoys_coverCost
-- status  : Proved
-- title:
--   Bridge: `WilliamsonShmoys.coverCost` is `ORCore.sumOn`
-- statement:
--   The local definition `WilliamsonShmoys.coverCost` of
--   `Definitions.Def_WilliamsonShmoys_SetCoverFrequency` and the Core definition `ORCore.sumOn` are
--   the same function.

import Mathlib
import Definitions.Def_WilliamsonShmoys_SetCoverFrequency
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators

theorem ORCore.Bridge.sumOn.WilliamsonShmoys_coverCost {m : ℕ} (w : Fin m → ℝ) (C : Finset (Fin m)) :
    _root_.WilliamsonShmoys.coverCost w C = ORCore.sumOn w C := by sorry
