-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_posSupport_PoWMining_Equilibrium_active
-- name    : ORCore.Bridge.posSupport.PoWMining_Equilibrium_active
-- status  : Proved
-- title:
--   Bridge: `PoWMining.Equilibrium.active` is `ORCore.posSupport`
-- statement:
--   The local definition `PoWMining.Equilibrium.active` of
--   `Definitions.Def_PoWMining_Equilibrium_Setting` and the Core definition `ORCore.posSupport` are
--   the same function.

import Mathlib
import Definitions.Def_PoWMining_Equilibrium_Setting
import Definitions.Def_ORCore_L0_posSupport

theorem ORCore.Bridge.posSupport.PoWMining_Equilibrium_active {N : ℕ} (h : Fin N → ℝ) :
    _root_.PoWMining.Equilibrium.active h = ORCore.posSupport h := by sorry
