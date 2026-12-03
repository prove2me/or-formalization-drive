-- Prove2me | solution 1 for ORCore.Bridge.totalNat.JacksonJobshop_Equilibrium_S

import Mathlib
import Definitions.Def_JacksonJobshop_Equilibrium_System
import Definitions.Def_ORCore_L0_totalNat

theorem solution {N : ℕ} (k : Fin N → ℕ) :
    _root_.JacksonJobshop.Equilibrium.S k = ORCore.totalNat k :=
  rfl
