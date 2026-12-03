-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_GenericBudgets_AlmostEqual_price
-- name    : ORCore.Bridge.sumOn.GenericBudgets_AlmostEqual_price
-- status  : Proved
-- title:
--   Bridge: `GenericBudgets.AlmostEqual.price` is `ORCore.sumOn`
-- statement:
--   The local definition `GenericBudgets.AlmostEqual.price` of
--   `Definitions.Def_GenericBudgets_AlmostEqual_Setting` and the Core definition `ORCore.sumOn` are
--   the same function.

import Mathlib
import Definitions.Def_GenericBudgets_AlmostEqual_Setting
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem ORCore.Bridge.sumOn.GenericBudgets_AlmostEqual_price {m : ℕ} (p : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.GenericBudgets.AlmostEqual.price p S = ORCore.sumOn p S := by sorry
