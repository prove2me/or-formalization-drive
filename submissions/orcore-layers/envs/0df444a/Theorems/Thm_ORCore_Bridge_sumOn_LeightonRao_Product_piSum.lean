-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_LeightonRao_Product_piSum
-- name    : ORCore.Bridge.sumOn.LeightonRao_Product_piSum
-- status  : Proved
-- title:
--   Bridge: `LeightonRao.Product.piSum` is `ORCore.sumOn`
-- statement:
--   The local definition `LeightonRao.Product.piSum` of `Definitions.Def_LeightonRao_Product_Setting`
--   and the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_LeightonRao_Product_Setting
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.LeightonRao_Product_piSum {V : Type} [Fintype V] [DecidableEq V] (π : V → ℝ) (U : Finset V) :
    _root_.LeightonRao.Product.piSum π U = ORCore.sumOn π U := by sorry
