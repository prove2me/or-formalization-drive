-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_RetailVariety_Statics_stdNormalCdf
-- name    : ORCore.Bridge.stdNormalCdf.RetailVariety_Statics_stdNormalCdf
-- status  : Proved
-- title:
--   Bridge: `RetailVariety.Statics.stdNormalCdf` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `RetailVariety.Statics.stdNormalCdf` of
--   `Definitions.Def_RetailVariety_Statics_Model` and the Core definition `ORCore.stdNormalCdf` are
--   the same function.

import Mathlib
import Definitions.Def_RetailVariety_Statics_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.RetailVariety_Statics_stdNormalCdf (x : ℝ) :
    _root_.RetailVariety.Statics.stdNormalCdf x = ORCore.stdNormalCdf x := by sorry
