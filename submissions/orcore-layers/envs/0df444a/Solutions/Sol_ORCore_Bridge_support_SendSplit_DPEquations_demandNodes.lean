-- Prove2me | solution 1 for ORCore.Bridge.support.SendSplit_DPEquations_demandNodes

import Mathlib
import Definitions.Def_SendSplit_DPEquations_Subproblem
import Definitions.Def_ORCore_L0_support

theorem solution {n : ℕ} (r : Fin n → ℝ) :
    _root_.SendSplit.DPEquations.demandNodes r = ORCore.support r :=
  rfl
