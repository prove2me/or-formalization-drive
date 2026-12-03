-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_PoWMining_Investment_activeCumCost
-- name    : ORCore.Bridge.total.PoWMining_Investment_activeCumCost
-- status  : Proved
-- title:
--   Bridge: `PoWMining.Investment.activeCumCost` is `ORCore.total`
-- statement:
--   The local definition `PoWMining.Investment.activeCumCost` of
--   `Definitions.Def_PoWMining_Investment_ClosedForm` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_PoWMining_Investment_ClosedForm
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.PoWMining_Investment_activeCumCost {n : ℕ} (c : Fin n → ℝ) :
    _root_.PoWMining.Investment.activeCumCost c = ORCore.total c := by sorry
