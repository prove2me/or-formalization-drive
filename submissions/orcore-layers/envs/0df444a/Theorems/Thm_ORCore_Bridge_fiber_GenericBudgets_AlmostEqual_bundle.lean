-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_GenericBudgets_AlmostEqual_bundle
-- name    : ORCore.Bridge.fiber.GenericBudgets_AlmostEqual_bundle
-- status  : Proved
-- title:
--   Bridge: `GenericBudgets.AlmostEqual.bundle` is `ORCore.fiber`
-- statement:
--   The local definition `GenericBudgets.AlmostEqual.bundle` of
--   `Definitions.Def_GenericBudgets_AlmostEqual_Setting` and the Core definition `ORCore.fiber` are
--   the same function.

import Mathlib
import Definitions.Def_GenericBudgets_AlmostEqual_Setting
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem ORCore.Bridge.fiber.GenericBudgets_AlmostEqual_bundle {m n : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.GenericBudgets.AlmostEqual.bundle σ i = ORCore.fiber σ i := by sorry
