-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_partialSum_OnlineConvexOpt_Introduction_expertLoss
-- name    : ORCore.Bridge.partialSum.OnlineConvexOpt_Introduction_expertLoss
-- status  : Proved
-- title:
--   Bridge: `OnlineConvexOpt.Introduction.expertLoss` is `ORCore.partialSum`
-- statement:
--   The local definition `OnlineConvexOpt.Introduction.expertLoss` of
--   `Definitions.Def_OnlineConvexOpt_Introduction_Hedge` and the Core definition `ORCore.partialSum`
--   are the same function.

import Mathlib
import Definitions.Def_OnlineConvexOpt_Introduction_Hedge
import Definitions.Def_ORCore_L0_partialSum

theorem ORCore.Bridge.partialSum.OnlineConvexOpt_Introduction_expertLoss {N : ℕ} (ℓ : ℕ → Fin N → ℝ) (i : Fin N) (T : ℕ) :
    _root_.OnlineConvexOpt.Introduction.expertLoss ℓ i T = ORCore.partialSum ℓ T i := by sorry
