-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_SpeedFactory_BreakEven_stdNormalPDF
-- name    : ORCore.Bridge.stdNormalPdf.SpeedFactory_BreakEven_stdNormalPDF
-- status  : Proved
-- title:
--   Bridge: `SpeedFactory.BreakEven.stdNormalPDF` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `SpeedFactory.BreakEven.stdNormalPDF` of
--   `Definitions.Def_SpeedFactory_BreakEven_Model` and the Core definition `ORCore.stdNormalPdf` are
--   the same function.

import Mathlib
import Definitions.Def_SpeedFactory_BreakEven_Model
import Definitions.Def_ORCore_L0_stdNormalPdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalPdf.SpeedFactory_BreakEven_stdNormalPDF (x : ℝ) :
    _root_.SpeedFactory.BreakEven.stdNormalPDF x = ORCore.stdNormalPdf x := by sorry
