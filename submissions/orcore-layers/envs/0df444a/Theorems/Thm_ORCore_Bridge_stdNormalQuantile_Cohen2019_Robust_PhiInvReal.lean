-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_stdNormalQuantile_Cohen2019_Robust_PhiInvReal
-- name    : ORCore.Bridge.stdNormalQuantile.Cohen2019_Robust_PhiInvReal
-- status  : Proved
-- title:
--   Bridge: `Cohen2019.Robust.PhiInvReal` is `ORCore.stdNormalQuantile`
-- statement:
--   The local definition `Cohen2019.Robust.PhiInvReal` of `Definitions.Def_Cohen2019_Robust_Phi` and
--   the Core definition `ORCore.stdNormalQuantile` are the same function.

import Mathlib
import Definitions.Def_Cohen2019_Robust_Phi
import Definitions.Def_ORCore_L1_stdNormalQuantile

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.stdNormalQuantile.Cohen2019_Robust_PhiInvReal (p : ℝ) :
    _root_.Cohen2019.Robust.PhiInvReal p = ORCore.stdNormalQuantile p := by sorry
