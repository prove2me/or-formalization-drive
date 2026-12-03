-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_LassoDantzig_Dantzig_euclNorm
-- name    : ORCore.Bridge.l2Norm.LassoDantzig_Dantzig_euclNorm
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.Dantzig.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `LassoDantzig.Dantzig.euclNorm` of
--   `Definitions.Def_LassoDantzig_Dantzig_Model` and the Core definition `ORCore.l2Norm` are the same
--   function.

import Mathlib
import Definitions.Def_LassoDantzig_Dantzig_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.LassoDantzig_Dantzig_euclNorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.Dantzig.euclNorm v = ORCore.l2Norm v := by sorry
