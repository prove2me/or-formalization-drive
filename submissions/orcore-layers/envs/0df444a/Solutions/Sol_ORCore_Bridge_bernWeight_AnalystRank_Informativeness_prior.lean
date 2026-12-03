-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.AnalystRank_Informativeness_prior

import Mathlib
import Definitions.Def_AnalystRank_Informativeness_Model
import Definitions.Def_ORCore_L0_bernWeight

open Set

theorem solution (q : ℝ) (ω : Bool) :
    _root_.AnalystRank.Informativeness.prior q ω = ORCore.bernWeight q ω :=
  rfl
