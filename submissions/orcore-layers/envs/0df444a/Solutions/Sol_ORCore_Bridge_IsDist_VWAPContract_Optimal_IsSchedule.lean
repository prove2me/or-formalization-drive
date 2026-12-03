-- Prove2me | solution 1 for ORCore.Bridge.IsDist.VWAPContract_Optimal_IsSchedule

import Mathlib
import Definitions.Def_VWAPContract_Optimal_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem solution {T : ℕ} (x : Fin T → ℝ) :
    _root_.VWAPContract.Optimal.IsSchedule x ↔ ORCore.IsDist x :=
  Iff.rfl
