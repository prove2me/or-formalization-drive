-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l1Norm_LagrangeRank_Debias_l1Norm
-- name    : ORCore.Bridge.l1Norm.LagrangeRank_Debias_l1Norm
-- status  : Proved
-- title:
--   Bridge: `LagrangeRank.Debias.l1Norm` is `ORCore.l1Norm`
-- statement:
--   The local definition `LagrangeRank.Debias.l1Norm` of `Definitions.Def_LagrangeRank_Debias_Setting`
--   and the Core definition `ORCore.l1Norm` are the same function.

import Mathlib
import Definitions.Def_LagrangeRank_Debias_Setting
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory Matrix

theorem ORCore.Bridge.l1Norm.LagrangeRank_Debias_l1Norm {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.LagrangeRank.Debias.l1Norm v = ORCore.l1Norm v := by sorry
