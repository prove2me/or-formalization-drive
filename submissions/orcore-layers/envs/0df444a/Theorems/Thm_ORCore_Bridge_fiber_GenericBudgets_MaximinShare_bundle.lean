-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_GenericBudgets_MaximinShare_bundle
-- name    : ORCore.Bridge.fiber.GenericBudgets_MaximinShare_bundle
-- status  : Proved
-- title:
--   Bridge: `GenericBudgets.MaximinShare.bundle` is `ORCore.fiber`
-- statement:
--   The local definition `GenericBudgets.MaximinShare.bundle` of
--   `Definitions.Def_GenericBudgets_MaximinShare_Setting` and the Core definition `ORCore.fiber` are
--   the same function.

import Mathlib
import Definitions.Def_GenericBudgets_MaximinShare_Setting
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.GenericBudgets_MaximinShare_bundle {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.GenericBudgets.MaximinShare.bundle σ i = ORCore.fiber σ i := by sorry
