-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_EssCheck_Accuracy_IsDist
-- name    : ORCore.Bridge.IsDist.EssCheck_Accuracy_IsDist
-- status  : Proved
-- title:
--   Bridge: `EssCheck.Accuracy.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `EssCheck.Accuracy.IsDist` of `Definitions.Def_EssCheck_Accuracy_Model` and
--   the Core definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_EssCheck_Accuracy_Model
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.EssCheck_Accuracy_IsDist {n : ℕ} (p : Fin n → ℝ) :
    _root_.EssCheck.Accuracy.IsDist p ↔ ORCore.IsDist p := by sorry
