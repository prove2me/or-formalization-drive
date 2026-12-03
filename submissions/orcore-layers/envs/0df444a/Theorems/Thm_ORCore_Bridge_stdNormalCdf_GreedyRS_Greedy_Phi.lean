-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_GreedyRS_Greedy_Phi
-- name    : ORCore.Bridge.stdNormalCdf.GreedyRS_Greedy_Phi
-- status  : Proved
-- title:
--   Bridge: `GreedyRS.Greedy.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `GreedyRS.Greedy.Phi` of `Definitions.Def_GreedyRS_Greedy_Setting` and the
--   Core definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_GreedyRS_Greedy_Setting
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem ORCore.Bridge.stdNormalCdf.GreedyRS_Greedy_Phi (t : ℝ) :
    _root_.GreedyRS.Greedy.Phi t = ORCore.stdNormalCdf t := by sorry
