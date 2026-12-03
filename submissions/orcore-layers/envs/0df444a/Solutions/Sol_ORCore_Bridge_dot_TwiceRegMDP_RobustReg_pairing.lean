-- Prove2me | solution 1 for ORCore.Bridge.dot.TwiceRegMDP_RobustReg_pairing

import Mathlib
import Definitions.Def_TwiceRegMDP_RobustReg_MDP
import Definitions.Def_ORCore_L0_dot

theorem solution {S : Type} [Fintype S] (v μ : S → ℝ) :
    _root_.TwiceRegMDP.RobustReg.pairing v μ = ORCore.dot v μ :=
  rfl
