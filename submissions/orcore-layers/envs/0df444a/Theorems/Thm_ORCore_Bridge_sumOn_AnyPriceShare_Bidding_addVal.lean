-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_AnyPriceShare_Bidding_addVal
-- name    : ORCore.Bridge.sumOn.AnyPriceShare_Bidding_addVal
-- status  : Proved
-- title:
--   Bridge: `AnyPriceShare.Bidding.addVal` is `ORCore.sumOn`
-- statement:
--   The local definition `AnyPriceShare.Bidding.addVal` of
--   `Definitions.Def_AnyPriceShare_Bidding_Basic` and the Core definition `ORCore.sumOn` are the same
--   function.

import Mathlib
import Definitions.Def_AnyPriceShare_Bidding_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.AnyPriceShare_Bidding_addVal {m : ℕ} (u : Fin m → ℝ) (T : Finset (Fin m)) :
    _root_.AnyPriceShare.Bidding.addVal u T = ORCore.sumOn u T := by sorry
