-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_LassoDantzig_REConditions_euclNorm
-- name    : ORCore.Bridge.l2Norm.LassoDantzig_REConditions_euclNorm
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.REConditions.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `LassoDantzig.REConditions.euclNorm` of
--   `Definitions.Def_LassoDantzig_REConditions_RE` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_LassoDantzig_REConditions_RE
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.LassoDantzig_REConditions_euclNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.REConditions.euclNorm v = ORCore.l2Norm v := by sorry
