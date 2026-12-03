-- Prove2me | solution 1 for ORCore.Bridge.IsDist.EssCheck_Accuracy_IsDist

import Mathlib
import Definitions.Def_EssCheck_Accuracy_Model
import Definitions.Def_ORCore_L0_IsDist

theorem solution {n : ℕ} (p : Fin n → ℝ) :
    _root_.EssCheck.Accuracy.IsDist p ↔ ORCore.IsDist p :=
  Iff.rfl
