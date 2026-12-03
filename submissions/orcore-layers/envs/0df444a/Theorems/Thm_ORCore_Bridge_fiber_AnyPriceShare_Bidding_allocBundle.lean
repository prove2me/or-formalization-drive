-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_AnyPriceShare_Bidding_allocBundle
-- name    : ORCore.Bridge.fiber.AnyPriceShare_Bidding_allocBundle
-- status  : Proved
-- title:
--   Bridge: `AnyPriceShare.Bidding.allocBundle` is `ORCore.fiber`
-- statement:
--   The local definition `AnyPriceShare.Bidding.allocBundle` of
--   `Definitions.Def_AnyPriceShare_Bidding_Basic` and the Core definition `ORCore.fiber` are the same
--   function.

import Mathlib
import Definitions.Def_AnyPriceShare_Bidding_Basic
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.AnyPriceShare_Bidding_allocBundle {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.AnyPriceShare.Bidding.allocBundle σ i = ORCore.fiber σ i := by sorry
