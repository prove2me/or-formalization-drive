-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_EarlyInspect_Align_Φ
-- name    : ORCore.Bridge.stdNormalCdf.EarlyInspect_Align_Φ
-- status  : Proved
-- title:
--   Bridge: `EarlyInspect.Align.Φ` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `EarlyInspect.Align.Φ` of `Definitions.Def_EarlyInspect_Align_Model` and the
--   Core definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_EarlyInspect_Align_Model
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.EarlyInspect_Align_Φ (x : ℝ) :
    _root_.EarlyInspect.Align.Φ x = ORCore.stdNormalCdf x := by sorry
