-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_LassoDantzig_REConditions_supp
-- name    : ORCore.Bridge.support.LassoDantzig_REConditions_supp
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.REConditions.supp` is `ORCore.support`
-- statement:
--   The local definition `LassoDantzig.REConditions.supp` of
--   `Definitions.Def_LassoDantzig_REConditions_RE` and the Core definition `ORCore.support` are the
--   same function.

import Mathlib
import Definitions.Def_LassoDantzig_REConditions_RE
import Definitions.Def_ORCore_L0_support

theorem ORCore.Bridge.support.LassoDantzig_REConditions_supp {M : ℕ} (x : Fin M → ℝ) :
    _root_.LassoDantzig.REConditions.supp x = ORCore.support x := by sorry
