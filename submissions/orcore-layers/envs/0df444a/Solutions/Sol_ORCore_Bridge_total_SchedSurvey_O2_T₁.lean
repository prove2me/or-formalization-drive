-- Prove2me | solution 1 for ORCore.Bridge.total.SchedSurvey_O2_T₁

import Mathlib
import Definitions.Def_SchedSurvey_O2_Model
import Definitions.Def_ORCore_L0_total

theorem solution {n : ℕ} (a : Fin n → ℝ) :
    _root_.SchedSurvey.O2.T₁ a = ORCore.total a :=
  rfl
