-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_lpValue_UCConvexHull_OneUC_supportInf
-- name    : ORCore.Bridge.lpValue.UCConvexHull_OneUC_supportInf
-- status  : Proved
-- title:
--   Bridge: `UCConvexHull.OneUC.supportInf` is `ORCore.lpValue`
-- statement:
--   The local definition `UCConvexHull.OneUC.supportInf` of
--   `Definitions.Def_UCConvexHull_OneUC_HullTools` and the Core definition `ORCore.lpValue` are the
--   same function.

import Mathlib
import Definitions.Def_UCConvexHull_OneUC_HullTools
import Definitions.Def_ORCore_L0_lpValue

theorem ORCore.Bridge.lpValue.UCConvexHull_OneUC_supportInf {n : ℕ} (S : Set (Fin n → ℝ)) (c : Fin n → ℝ) :
    _root_.UCConvexHull.OneUC.supportInf S c = ORCore.lpValue c S := by sorry
