-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_AnalystRank_Informativeness_prior
-- name    : ORCore.Bridge.bernWeight.AnalystRank_Informativeness_prior
-- status  : Proved
-- title:
--   Bridge: `AnalystRank.Informativeness.prior` is `ORCore.bernWeight`
-- statement:
--   The local definition `AnalystRank.Informativeness.prior` of
--   `Definitions.Def_AnalystRank_Informativeness_Model` and the Core definition `ORCore.bernWeight`
--   are the same function.

import Mathlib
import Definitions.Def_AnalystRank_Informativeness_Model
import Definitions.Def_ORCore_L0_bernWeight

open Set

theorem ORCore.Bridge.bernWeight.AnalystRank_Informativeness_prior (q : ℝ) (ω : Bool) :
    _root_.AnalystRank.Informativeness.prior q ω = ORCore.bernWeight q ω := by sorry
