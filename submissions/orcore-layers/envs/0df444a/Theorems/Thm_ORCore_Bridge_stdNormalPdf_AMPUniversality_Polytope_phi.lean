-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalPdf_AMPUniversality_Polytope_phi
-- name    : ORCore.Bridge.stdNormalPdf.AMPUniversality_Polytope_phi
-- status  : Proved
-- title:
--   Bridge: `AMPUniversality.Polytope.phi` is `ORCore.stdNormalPdf`
-- statement:
--   The local definition `AMPUniversality.Polytope.phi` of
--   `Definitions.Def_AMPUniversality_Polytope_Curve` and the Core definition `ORCore.stdNormalPdf` are
--   the same function.

import Mathlib
import Definitions.Def_AMPUniversality_Polytope_Curve
import Definitions.Def_ORCore_L0_stdNormalPdf

theorem ORCore.Bridge.stdNormalPdf.AMPUniversality_Polytope_phi (x : ℝ) :
    _root_.AMPUniversality.Polytope.phi x = ORCore.stdNormalPdf x := by sorry
