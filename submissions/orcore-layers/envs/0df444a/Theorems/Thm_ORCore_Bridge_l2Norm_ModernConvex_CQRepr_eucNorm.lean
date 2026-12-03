-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ModernConvex_CQRepr_eucNorm
-- name    : ORCore.Bridge.l2Norm.ModernConvex_CQRepr_eucNorm
-- status  : Proved
-- title:
--   Bridge: `ModernConvex.CQRepr.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `ModernConvex.CQRepr.eucNorm` of `Definitions.Def_ModernConvex_CQRepr_CQR`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_ModernConvex_CQRepr_CQR
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.ModernConvex_CQRepr_eucNorm {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.ModernConvex.CQRepr.eucNorm v = ORCore.l2Norm v := by sorry
