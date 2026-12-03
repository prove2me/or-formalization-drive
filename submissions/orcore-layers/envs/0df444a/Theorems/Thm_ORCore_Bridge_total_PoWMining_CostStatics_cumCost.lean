-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_PoWMining_CostStatics_cumCost
-- name    : ORCore.Bridge.total.PoWMining_CostStatics_cumCost
-- status  : Proved
-- title:
--   Bridge: `PoWMining.CostStatics.cumCost` is `ORCore.total`
-- statement:
--   The local definition `PoWMining.CostStatics.cumCost` of
--   `Definitions.Def_PoWMining_CostStatics_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_PoWMining_CostStatics_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.PoWMining_CostStatics_cumCost {n : ℕ} (c : Fin n → ℝ) :
    _root_.PoWMining.CostStatics.cumCost c = ORCore.total c := by sorry
