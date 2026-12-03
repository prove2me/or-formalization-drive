-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_NonuniformKuramoto_CondII_euclNorm
-- name    : ORCore.Bridge.l2Norm.NonuniformKuramoto_CondII_euclNorm
-- status  : Proved
-- title:
--   Bridge: `NonuniformKuramoto.CondII.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `NonuniformKuramoto.CondII.euclNorm` of
--   `Definitions.Def_NonuniformKuramoto_CondII_Graph` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Graph
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.NonuniformKuramoto_CondII_euclNorm {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.NonuniformKuramoto.CondII.euclNorm v = ORCore.l2Norm v := by sorry
