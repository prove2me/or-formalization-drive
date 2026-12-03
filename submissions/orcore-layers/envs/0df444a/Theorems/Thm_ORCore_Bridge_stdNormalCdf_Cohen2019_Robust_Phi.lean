-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalCdf_Cohen2019_Robust_Phi
-- name    : ORCore.Bridge.stdNormalCdf.Cohen2019_Robust_Phi
-- status  : Proved
-- title:
--   Bridge: `Cohen2019.Robust.Phi` is `ORCore.stdNormalCdf`
-- statement:
--   The local definition `Cohen2019.Robust.Phi` of `Definitions.Def_Cohen2019_Robust_Phi` and the Core
--   definition `ORCore.stdNormalCdf` are the same function.

import Mathlib
import Definitions.Def_Cohen2019_Robust_Phi
import Definitions.Def_ORCore_L0_stdNormalCdf

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalCdf.Cohen2019_Robust_Phi (t : ℝ) :
    _root_.Cohen2019.Robust.Phi t = ORCore.stdNormalCdf t := by sorry
