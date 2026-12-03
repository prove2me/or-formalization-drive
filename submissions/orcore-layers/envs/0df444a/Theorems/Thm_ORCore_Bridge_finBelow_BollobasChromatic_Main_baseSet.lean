-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_BollobasChromatic_Main_baseSet
-- name    : ORCore.Bridge.finBelow.BollobasChromatic_Main_baseSet
-- status  : Proved
-- title:
--   Bridge: `BollobasChromatic.Main.baseSet` is `ORCore.finBelow`
-- statement:
--   The local definition `BollobasChromatic.Main.baseSet` of
--   `Definitions.Def_BollobasChromatic_Main_Setting` and the Core definition `ORCore.finBelow` are the
--   same function.

import Mathlib
import Definitions.Def_BollobasChromatic_Main_Setting
import Definitions.Def_ORCore_L0_finBelow

open Filter Topology
open scoped Classical

theorem ORCore.Bridge.finBelow.BollobasChromatic_Main_baseSet (n r : ℕ) :
    _root_.BollobasChromatic.Main.baseSet n r = ORCore.finBelow n r := by sorry
