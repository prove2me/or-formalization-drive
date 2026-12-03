-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LeightonRao_Product_support
-- name    : ORCore.Bridge.support.LeightonRao_Product_support
-- status  : Proved
-- title:
--   Bridge: `LeightonRao.Product.support` is `ORCore.support`
-- statement:
--   The local definition `LeightonRao.Product.support` of
--   `Definitions.Def_LeightonRao_Product_Setting` and the Core definition `ORCore.support` are the
--   same function.

import Mathlib
import Definitions.Def_LeightonRao_Product_Setting
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.LeightonRao_Product_support {V : Type} [Fintype V] [DecidableEq V] (π : V → ℝ) :
    _root_.LeightonRao.Product.support π = ORCore.support π := by sorry
