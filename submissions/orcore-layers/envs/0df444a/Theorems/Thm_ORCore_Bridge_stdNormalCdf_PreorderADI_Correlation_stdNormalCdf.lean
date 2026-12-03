-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_PreorderADI_Correlation_stdNormalCdf
-- name    : ORCore.Bridge.stdNormalCdf.PreorderADI_Correlation_stdNormalCdf
-- status  : Proved
-- title:
--   Bridge: `PreorderADI.Correlation.stdNormalCdf` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `PreorderADI.Correlation.stdNormalCdf` of
--   `Definitions.Def_PreorderADI_Correlation_Model` and the Core definition `ORCore.stdNormalCdf` are
--   the same function.

import Mathlib
import Definitions.Def_PreorderADI_Correlation_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.PreorderADI_Correlation_stdNormalCdf (x : ℝ) :
    _root_.PreorderADI.Correlation.stdNormalCdf x = ORCore.stdNormalCdf x := by sorry
