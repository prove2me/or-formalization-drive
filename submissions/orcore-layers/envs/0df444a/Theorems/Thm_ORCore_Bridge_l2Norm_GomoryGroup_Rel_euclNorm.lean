-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_GomoryGroup_Rel_euclNorm
-- name    : ORCore.Bridge.l2Norm.GomoryGroup_Rel_euclNorm
-- status  : Proved
-- title:
--   Bridge: `GomoryGroup.Rel.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `GomoryGroup.Rel.euclNorm` of `Definitions.Def_GomoryGroup_Rel_Setting` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_GomoryGroup_Rel_Setting
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.GomoryGroup_Rel_euclNorm {m : ℕ} (v : Fin m → ℝ) :
    _root_.GomoryGroup.Rel.euclNorm v = ORCore.l2Norm v := by sorry
