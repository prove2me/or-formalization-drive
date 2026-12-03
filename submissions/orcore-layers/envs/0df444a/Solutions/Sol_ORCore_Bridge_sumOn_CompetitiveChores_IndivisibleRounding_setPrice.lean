-- Prove2me | solution 1 for ORCore.Bridge.sumOn.CompetitiveChores_IndivisibleRounding_setPrice

import Mathlib
import Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem solution {m : ℕ} (p : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.CompetitiveChores.IndivisibleRounding.setPrice p S = ORCore.sumOn p S :=
  rfl
