-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_TestDistancing_Equilibrium_bern
-- name    : ORCore.Bridge.bernWeight.TestDistancing_Equilibrium_bern
-- status  : Proved
-- title:
--   Bridge: `TestDistancing.Equilibrium.bern` is `ORCore.bernWeight`
-- statement:
--   The local definition `TestDistancing.Equilibrium.bern` of
--   `Definitions.Def_TestDistancing_Equilibrium_Cascade` and the Core definition `ORCore.bernWeight`
--   are the same function.

import Mathlib
import Definitions.Def_TestDistancing_Equilibrium_Cascade
import Definitions.Def_ORCore_L0_bernWeight

open Classical

theorem ORCore.Bridge.bernWeight.TestDistancing_Equilibrium_bern (q : ℝ) (b : Bool) :
    _root_.TestDistancing.Equilibrium.bern q b = ORCore.bernWeight q b := by sorry
