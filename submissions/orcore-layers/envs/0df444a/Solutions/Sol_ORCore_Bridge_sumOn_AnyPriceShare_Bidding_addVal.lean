-- Prove2me | solution 1 for ORCore.Bridge.sumOn.AnyPriceShare_Bidding_addVal

import Mathlib
import Definitions.Def_AnyPriceShare_Bidding_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem solution {m : ℕ} (u : Fin m → ℝ) (T : Finset (Fin m)) :
    _root_.AnyPriceShare.Bidding.addVal u T = ORCore.sumOn u T :=
  rfl
