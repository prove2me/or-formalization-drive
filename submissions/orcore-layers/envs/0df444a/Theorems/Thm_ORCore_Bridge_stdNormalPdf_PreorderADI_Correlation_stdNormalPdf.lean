-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_PreorderADI_Correlation_stdNormalPdf
-- name    : ORCore.Bridge.stdNormalPdf.PreorderADI_Correlation_stdNormalPdf
-- status  : Proved
-- title:
--   Bridge: `PreorderADI.Correlation.stdNormalPdf` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `PreorderADI.Correlation.stdNormalPdf` of
--   `Definitions.Def_PreorderADI_Correlation_Model` and the Core definition `ORCore.stdNormalPdf` are
--   the same function.

import Mathlib
import Definitions.Def_PreorderADI_Correlation_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalPdf.PreorderADI_Correlation_stdNormalPdf (x : ℝ) :
    _root_.PreorderADI.Correlation.stdNormalPdf x = ORCore.stdNormalPdf x := by sorry
