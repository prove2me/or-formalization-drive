-- Prove2me | solution 1 for ORCore.Bridge.fiber.AnyPriceShare_Bidding_allocBundle

import Mathlib
import Definitions.Def_AnyPriceShare_Bidding_Basic
import Definitions.Def_ORCore_L0_fiber

theorem solution {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.AnyPriceShare.Bidding.allocBundle σ i = ORCore.fiber σ i :=
  rfl
