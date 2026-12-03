-- Prove2me | solution 1 for ORCore.Bridge.finBelow.BollobasChromatic_Main_baseSet

import Mathlib
import Definitions.Def_BollobasChromatic_Main_Setting
import Definitions.Def_ORCore_L0_finBelow

open Filter Topology
open scoped Classical

theorem solution (n r : ℕ) :
    _root_.BollobasChromatic.Main.baseSet n r = ORCore.finBelow n r :=
  rfl
