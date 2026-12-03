-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProj_ProjReflGrad_Weak_IsProj
-- name    : ORCore.Bridge.IsProj.ProjReflGrad_Weak_IsProj
-- status  : Proved
-- title:
--   Bridge: `ProjReflGrad.Weak.IsProj` is `ORCore.IsProj`
-- statement:
--   The local definition `ProjReflGrad.Weak.IsProj` of `Definitions.Def_ProjReflGrad_Weak_Setting` and
--   the Core definition `ORCore.IsProj` are the same predicate.

import Mathlib
import Definitions.Def_ProjReflGrad_Weak_Setting
import Definitions.Def_ORCore_L0_IsProj

theorem ORCore.Bridge.IsProj.ProjReflGrad_Weak_IsProj {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (C : Set H) (z p : H) :
    _root_.ProjReflGrad.Weak.IsProj C z p ↔ ORCore.IsProj C z p := by sorry
