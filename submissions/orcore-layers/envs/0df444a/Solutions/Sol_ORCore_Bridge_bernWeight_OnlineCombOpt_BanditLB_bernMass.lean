-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.OnlineCombOpt_BanditLB_bernMass

import Mathlib
import Definitions.Def_OnlineCombOpt_BanditLB_Games
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (p : ℝ) (b : Bool) :
    _root_.OnlineCombOpt.BanditLB.bernMass p b = ORCore.bernWeight p b :=
  rfl
