-- Prove2me | solution 1 for ORCore.Bridge.posSupport.PoWMining_Equilibrium_active

import Mathlib
import Definitions.Def_PoWMining_Equilibrium_Setting
import Definitions.Def_ORCore_L0_posSupport

theorem solution {N : ℕ} (h : Fin N → ℝ) :
    _root_.PoWMining.Equilibrium.active h = ORCore.posSupport h :=
  rfl
