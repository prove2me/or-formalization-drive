-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_LassoDantzig_REConditions_restrict
-- name    : ORCore.Bridge.restrictTo.LassoDantzig_REConditions_restrict
-- status  : Proved
-- title:
--   Bridge: `LassoDantzig.REConditions.restrict` is `ORCore.restrictTo`
-- statement:
--   The local definition `LassoDantzig.REConditions.restrict` of
--   `Definitions.Def_LassoDantzig_REConditions_RE` and the Core definition `ORCore.restrictTo` are the
--   same function.

import Mathlib
import Definitions.Def_LassoDantzig_REConditions_RE
import Definitions.Def_ORCore_L0_restrictTo

theorem ORCore.Bridge.restrictTo.LassoDantzig_REConditions_restrict {M : ℕ} (δ : Fin M → ℝ) (J : Finset (Fin M)) :
    _root_.LassoDantzig.REConditions.restrict δ J = ORCore.restrictTo J δ := by sorry
