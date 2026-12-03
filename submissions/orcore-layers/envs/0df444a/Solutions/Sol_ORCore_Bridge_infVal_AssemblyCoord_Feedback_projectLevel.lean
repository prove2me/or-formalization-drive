-- Prove2me | solution 1 for ORCore.Bridge.infVal.AssemblyCoord_Feedback_projectLevel

import Mathlib
import Definitions.Def_AssemblyCoord_Feedback_Model
import Definitions.Def_ORCore_L0_infVal

theorem solution {M : ℕ} (x : Fin M → ℝ) :
    _root_.AssemblyCoord.Feedback.projectLevel x = ORCore.infVal x :=
  rfl
