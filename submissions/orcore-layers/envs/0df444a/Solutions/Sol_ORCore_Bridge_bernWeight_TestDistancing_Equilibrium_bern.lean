-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.TestDistancing_Equilibrium_bern

import Mathlib
import Definitions.Def_TestDistancing_Equilibrium_Cascade
import Definitions.Def_ORCore_L0_bernWeight

open Classical

theorem solution (q : ℝ) (b : Bool) :
    _root_.TestDistancing.Equilibrium.bern q b = ORCore.bernWeight q b :=
  rfl
