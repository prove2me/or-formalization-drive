-- Prove2me | solution 1 for ORCore.Bridge.totalNat.SchedComplexity_Tardiness_bigA

import Mathlib
import Definitions.Def_SchedComplexity_Tardiness_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem solution {t : ℕ} (a : Fin t → ℕ) :
    _root_.SchedComplexity.Tardiness.bigA a = ORCore.totalNat a :=
  rfl
