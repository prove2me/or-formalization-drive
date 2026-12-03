-- Prove2me | solution 1 for ORCore.Bridge.totalNat.SchedComplexity_TotalCompletion_sumA

import Mathlib
import Definitions.Def_SchedComplexity_TotalCompletion_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem solution {t : ℕ} (a : Fin t → ℕ) :
    _root_.SchedComplexity.TotalCompletion.sumA a = ORCore.totalNat a :=
  rfl
