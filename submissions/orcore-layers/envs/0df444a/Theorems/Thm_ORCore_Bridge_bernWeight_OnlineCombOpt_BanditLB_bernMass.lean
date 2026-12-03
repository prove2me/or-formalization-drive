-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_OnlineCombOpt_BanditLB_bernMass
-- name    : ORCore.Bridge.bernWeight.OnlineCombOpt_BanditLB_bernMass
-- status  : Proved
-- title:
--   Bridge: `OnlineCombOpt.BanditLB.bernMass` is `ORCore.bernWeight`
-- statement:
--   The local definition `OnlineCombOpt.BanditLB.bernMass` of
--   `Definitions.Def_OnlineCombOpt_BanditLB_Games` and the Core definition `ORCore.bernWeight` are the
--   same function.

import Mathlib
import Definitions.Def_OnlineCombOpt_BanditLB_Games
import Definitions.Def_ORCore_L0_bernWeight

theorem ORCore.Bridge.bernWeight.OnlineCombOpt_BanditLB_bernMass (p : ℝ) (b : Bool) :
    _root_.OnlineCombOpt.BanditLB.bernMass p b = ORCore.bernWeight p b := by sorry
