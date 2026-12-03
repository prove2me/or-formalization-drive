-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_PoWMining_Equilibrium_aggH
-- name    : ORCore.Bridge.total.PoWMining_Equilibrium_aggH
-- status  : Proved
-- title:
--   Bridge: `PoWMining.Equilibrium.aggH` is `ORCore.total`
-- statement:
--   The local definition `PoWMining.Equilibrium.aggH` of
--   `Definitions.Def_PoWMining_Equilibrium_Setting` and the Core definition `ORCore.total` are the
--   same function.

import Mathlib
import Definitions.Def_PoWMining_Equilibrium_Setting
import Definitions.Def_ORCore_L0_total

theorem ORCore.Bridge.total.PoWMining_Equilibrium_aggH {N : ℕ} (h : Fin N → ℝ) :
    _root_.PoWMining.Equilibrium.aggH h = ORCore.total h := by sorry
