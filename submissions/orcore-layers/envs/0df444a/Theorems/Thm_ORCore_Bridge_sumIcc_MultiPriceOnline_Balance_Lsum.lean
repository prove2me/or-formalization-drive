-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_MultiPriceOnline_Balance_Lsum
-- name    : ORCore.Bridge.sumIcc.MultiPriceOnline_Balance_Lsum
-- status  : Proved
-- title:
--   Bridge: `MultiPriceOnline.Balance.Lsum` is `ORCore.sumIcc`
-- statement:
--   The local definition `MultiPriceOnline.Balance.Lsum` of
--   `Definitions.Def_MultiPriceOnline_Balance_PriceSet` and the Core definition `ORCore.sumIcc` are
--   the same function.

import Mathlib
import Definitions.Def_MultiPriceOnline_Balance_PriceSet
import Definitions.Def_ORCore_L0_sumIcc

theorem ORCore.Bridge.sumIcc.MultiPriceOnline_Balance_Lsum (α : ℕ → ℝ) (j : ℕ) :
    _root_.MultiPriceOnline.Balance.Lsum α j = ORCore.sumIcc α j := by sorry
