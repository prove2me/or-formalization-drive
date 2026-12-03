-- Prove2me | solution 1 for ORCore.Bridge.total.PoWMining_Equilibrium_aggH

import Mathlib
import Definitions.Def_PoWMining_Equilibrium_Setting
import Definitions.Def_ORCore_L0_total

theorem solution {N : ℕ} (h : Fin N → ℝ) :
    _root_.PoWMining.Equilibrium.aggH h = ORCore.total h :=
  rfl
