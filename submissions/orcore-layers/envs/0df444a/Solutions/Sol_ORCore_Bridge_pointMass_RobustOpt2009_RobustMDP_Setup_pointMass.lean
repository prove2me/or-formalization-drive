-- Prove2me | solution 1 for ORCore.Bridge.pointMass.RobustOpt2009_RobustMDP_Setup_pointMass

import Mathlib
import Definitions.Def_RobustOpt2009_RobustMDP_Setup
import Definitions.Def_ORCore_L0_pointMass

theorem solution {n : ℕ} (i : Fin n) :
    _root_.RobustOpt2009.RobustMDP.Setup.pointMass i = ORCore.pointMass i :=
  rfl
