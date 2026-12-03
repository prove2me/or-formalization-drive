-- Prove2me | solution 1 for ORCore.Bridge.partialSum.OnlineConvexOpt_Introduction_expertLoss

import Mathlib
import Definitions.Def_OnlineConvexOpt_Introduction_Hedge
import Definitions.Def_ORCore_L0_partialSum

theorem solution {N : ℕ} (ℓ : ℕ → Fin N → ℝ) (i : Fin N) (T : ℕ) :
    _root_.OnlineConvexOpt.Introduction.expertLoss ℓ i T = ORCore.partialSum ℓ T i :=
  rfl
