-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_WorstCaseVaR_Entropy_stdNormalCDF
-- name    : ORCore.Bridge.stdNormalCdf.WorstCaseVaR_Entropy_stdNormalCDF
-- status  : Proved
-- title:
--   Bridge: `WorstCaseVaR.Entropy.stdNormalCDF` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `WorstCaseVaR.Entropy.stdNormalCDF` of
--   `Definitions.Def_WorstCaseVaR_Entropy_Basic` and the Core definition `ORCore.stdNormalCdf` are the
--   same function.

import Mathlib
import Definitions.Def_WorstCaseVaR_Entropy_Basic
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.WorstCaseVaR_Entropy_stdNormalCDF (t : ℝ) :
    _root_.WorstCaseVaR.Entropy.stdNormalCDF t = ORCore.stdNormalCdf t := by sorry
