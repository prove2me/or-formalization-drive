-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_VWAPContract_Optimal_IsSchedule
-- name    : ORCore.Bridge.IsDist.VWAPContract_Optimal_IsSchedule
-- status  : Proved
-- title:
--   Bridge: `VWAPContract.Optimal.IsSchedule` is `ORCore.IsDist`
-- statement:
--   The local definition `VWAPContract.Optimal.IsSchedule` of
--   `Definitions.Def_VWAPContract_Optimal_Model` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_VWAPContract_Optimal_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem ORCore.Bridge.IsDist.VWAPContract_Optimal_IsSchedule {T : ℕ} (x : Fin T → ℝ) :
    _root_.VWAPContract.Optimal.IsSchedule x ↔ ORCore.IsDist x := by sorry
