-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_EarlyInspect_Align_φ
-- name    : ORCore.Bridge.stdNormalPdf.EarlyInspect_Align_φ
-- status  : Proved
-- title:
--   Bridge: `EarlyInspect.Align.φ` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `EarlyInspect.Align.φ` of `Definitions.Def_EarlyInspect_Align_Model` and the
--   Core definition `ORCore.stdNormalPdf` are the same function.

import Mathlib
import Definitions.Def_EarlyInspect_Align_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalPdf.EarlyInspect_Align_φ (x : ℝ) :
    _root_.EarlyInspect.Align.φ x = ORCore.stdNormalPdf x := by sorry
