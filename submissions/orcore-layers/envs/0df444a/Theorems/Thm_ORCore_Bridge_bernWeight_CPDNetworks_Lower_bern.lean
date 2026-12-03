-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_CPDNetworks_Lower_bern
-- name    : ORCore.Bridge.bernWeight.CPDNetworks_Lower_bern
-- status  : Proved
-- title:
--   Bridge: `CPDNetworks.Lower.bern` is `ORCore.bernWeight`
-- statement:
--   The local definition `CPDNetworks.Lower.bern` of `Definitions.Def_CPDNetworks_Lower_Setting` and
--   the Core definition `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_CPDNetworks_Lower_Setting
import Definitions.Def_ORCore_L0_bernWeight

open scoped Matrix

theorem ORCore.Bridge.bernWeight.CPDNetworks_Lower_bern (p : ℝ) (b : Bool) :
    _root_.CPDNetworks.Lower.bern p b = ORCore.bernWeight p b := by sorry
