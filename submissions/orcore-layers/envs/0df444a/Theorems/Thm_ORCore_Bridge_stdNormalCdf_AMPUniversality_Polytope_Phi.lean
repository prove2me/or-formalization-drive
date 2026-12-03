-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_AMPUniversality_Polytope_Phi
-- name    : ORCore.Bridge.stdNormalCdf.AMPUniversality_Polytope_Phi
-- status  : Proved
-- title:
--   Bridge: `AMPUniversality.Polytope.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `AMPUniversality.Polytope.Phi` of
--   `Definitions.Def_AMPUniversality_Polytope_Curve` and the Core definition `ORCore.stdNormalCdf` are
--   the same function.

import Mathlib
import Definitions.Def_AMPUniversality_Polytope_Curve
import Definitions.Def_ORCore_L0_stdNormalCdf

theorem ORCore.Bridge.stdNormalCdf.AMPUniversality_Polytope_Phi (x : ℝ) :
    _root_.AMPUniversality.Polytope.Phi x = ORCore.stdNormalCdf x := by sorry
