-- Prove2me | solution 1 for ORCore.Bridge.sumOn.SendSplit_DPEquations_demandSum

import Mathlib
import Definitions.Def_SendSplit_DPEquations_Subproblem
import Definitions.Def_ORCore_L0_sumOn

theorem solution {n : ℕ} (r : Fin n → ℝ) (I : Finset (Fin n)) :
    _root_.SendSplit.DPEquations.demandSum r I = ORCore.sumOn r I :=
  rfl
