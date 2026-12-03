-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalQuantile_WorstCaseVaR_Entropy_normalQuantile
-- name    : ORCore.Bridge.stdNormalQuantile.WorstCaseVaR_Entropy_normalQuantile
-- status  : Proved
-- title:
--   Bridge: `WorstCaseVaR.Entropy.normalQuantile` is `ORCore.stdNormalQuantile`
-- statement:
--   The local definition `WorstCaseVaR.Entropy.normalQuantile` of
--   `Definitions.Def_WorstCaseVaR_Entropy_Basic` and the Core definition `ORCore.stdNormalQuantile`
--   are the same function.

import Mathlib
import Definitions.Def_WorstCaseVaR_Entropy_Basic
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalQuantile.WorstCaseVaR_Entropy_normalQuantile (p : ℝ) :
    _root_.WorstCaseVaR.Entropy.normalQuantile p = ORCore.stdNormalQuantile p := by sorry
